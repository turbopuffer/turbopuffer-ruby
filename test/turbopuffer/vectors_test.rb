# frozen_string_literal: true

require_relative "test_helper"
# `lib/turbopuffer.rb` loads this along with the rest of `lib/turbopuffer/custom/`, but
# requiring it here too keeps these tests running in a checkout generated before it did.
require_relative "../../lib/turbopuffer/custom/vectors"

class Turbopuffer::Test::VectorsTest < Minitest::Test
  extend Minitest::Serial
  include WebMock::API

  def test_encode
    assert_equal("AAAAPwAAoL8AAEBA", Turbopuffer::Vectors.encode([0.5, -1.25, 3.0]))
    assert_equal("AACAPw==", Turbopuffer::Vectors.encode([1.0]))
    assert_equal("AACAPwAAAEA=", Turbopuffer::Vectors.encode([1.0, 2.0]))
    assert_equal("AACAPwAAAEA=", Turbopuffer::Vectors.encode([1, 2]))
    assert_equal("", Turbopuffer::Vectors.encode([]))
  end

  def test_decode_f32
    assert_equal([0.5, -1.25, 3.0], Turbopuffer::Vectors.decode("AAAAPwAAoL8AAEBA"))
    assert_equal([1.0], Turbopuffer::Vectors.decode("AACAPw==", dtype: "f32"))
    assert_equal([], Turbopuffer::Vectors.decode(""))
  end

  def test_decode_f16
    halves = [0x3c00, 0xc000, 0x3800, 0x7bff, 0x0001, 0x8000, 0x7c00, 0xfc00]
    encoded = [halves.pack("v*")].pack("m0")
    decoded = Turbopuffer::Vectors.decode(encoded, dtype: :f16)
    assert_equal(
      [1.0, -2.0, 0.5, 65_504.0, 2.0**-24, -0.0, Float::INFINITY, -Float::INFINITY],
      decoded
    )
    # Negative zero.
    assert_equal(-Float::INFINITY, 1.0 / decoded[5])
    assert_predicate(Turbopuffer::Vectors.decode([[0x7e00].pack("v*")].pack("m0"), dtype: :f16).first, :nan?)
  end

  def test_decode_i8
    encoded = [[-128, -1, 0, 5, 127].pack("c*")].pack("m0")
    assert_equal([-128, -1, 0, 5, 127], Turbopuffer::Vectors.decode(encoded, dtype: :i8))
  end

  def test_decode_returns_arrays_as_they_are
    vector = [1.0, 2.0]
    assert_same(vector, Turbopuffer::Vectors.decode(vector))
    assert_same(vector, Turbopuffer::Vectors.decode(vector, dtype: :f16))
  end

  def test_decode_rejects_invalid_input
    assert_raises(ArgumentError) { Turbopuffer::Vectors.decode("not base64!") }
    # 3 bytes, which isn't a whole number of `f32`s or `f16`s.
    assert_raises(ArgumentError) { Turbopuffer::Vectors.decode("AAAA") }
    assert_raises(ArgumentError) { Turbopuffer::Vectors.decode("AAAA", dtype: :f16) }
    assert_equal([0, 0, 0], Turbopuffer::Vectors.decode("AAAA", dtype: :i8))
    assert_raises(ArgumentError) { Turbopuffer::Vectors.decode("AACAPw==", dtype: :f64) }
  end

  def test_round_trip
    vector = [0.25, -1.5, 1024.0, 3.0e-5]
    decoded = Turbopuffer::Vectors.decode(Turbopuffer::Vectors.encode(vector))
    vector.zip(decoded).each { |expected, actual| assert_in_delta(expected, actual, expected.abs * 1e-6) }
  end

  def test_encodes_upserted_rows
    params = {
      upsert_rows: [
        {
          id: 1,
          vector: [1.0, 2.0],
          image: [5, -12, 100],
          ignored: [1.0, 2.0],
          disabled: [1.0, 2.0],
          tags: [[1.0, 2.0]],
          title: "Overnight oats"
        },
        {id: 2, vector: [], image: nil},
        {id: 3, vector: "AACAPwAAAEA="}
      ],
      schema: {
        image: {type: "[3]i8", ann: {distance_metric: "cosine_distance"}},
        ignored: {type: "[2]f32"},
        disabled: {type: "[2]f32", ann: false},
        tags: {type: "[][2]f32", ann: true},
        title: "string"
      }
    }

    encoded = Turbopuffer::Vectors.encode_write_params(params)

    assert_equal(
      [
        {
          id: 1,
          vector: "AACAPwAAAEA=",
          image: "AACgQAAAQMEAAMhC",
          ignored: [1.0, 2.0],
          disabled: [1.0, 2.0],
          tags: [[1.0, 2.0]],
          title: "Overnight oats"
        },
        {id: 2, vector: [], image: nil},
        {id: 3, vector: "AACAPwAAAEA="}
      ],
      encoded[:upsert_rows]
    )
    assert_same(params[:schema], encoded[:schema])
  end

  def test_encodes_upserted_columns
    params = {
      upsert_columns: {
        id: [1, 2],
        vector: [[1.0, 2.0], [3.0, 4.0]],
        image: [[1.0, 2.0], nil],
        views: [1, 2]
      },
      schema: {image: {type: "[2]f32", ann: true}}
    }

    assert_equal(
      {
        id: [1, 2],
        vector: %w[AACAPwAAAEA= AABAQAAAgEA=],
        image: ["AACAPwAAAEA=", nil],
        views: [1, 2]
      },
      Turbopuffer::Vectors.encode_write_params(params)[:upsert_columns]
    )
  end

  def test_leaves_a_single_vector_column_as_numbers
    params = {upsert_columns: {id: [1, 2], vector: [1.0, 2.0, 3.0, 4.0]}}
    assert_same(params, Turbopuffer::Vectors.encode_write_params(params))
  end

  def test_leaves_patches_as_numbers
    params = {
      patch_rows: [{id: 1, vector: [1.0, 2.0]}],
      patch_columns: {id: [1], vector: [[1.0, 2.0]]}
    }
    assert_same(params, Turbopuffer::Vectors.encode_write_params(params))
  end

  def test_encodes_string_keys
    params = {
      "upsert_rows" => [{"id" => 1, "vector" => [1.0, 2.0], "image" => [1.0]}],
      "upsert_columns" => {"id" => [2], "image" => [[1.0, 2.0]]},
      "schema" => {"image" => {"type" => "[1]f32", "ann" => true}}
    }

    encoded = Turbopuffer::Vectors.encode_write_params(params)

    assert_equal(
      [{"id" => 1, "vector" => "AACAPwAAAEA=", "image" => "AACAPw=="}],
      encoded["upsert_rows"]
    )
    assert_equal({"id" => [2], "image" => ["AACAPwAAAEA="]}, encoded["upsert_columns"])
  end

  def test_encodes_models
    params = Turbopuffer::NamespaceWriteParams.new(
      upsert_rows: [Turbopuffer::Row.new(id: 1, vector: [1.0, 2.0], image: [1.0])],
      upsert_columns: Turbopuffer::Columns.new(id: [2], vector: [[1.0, 2.0]]),
      schema: {image: Turbopuffer::AttributeSchemaConfig.new(type: "[1]f32", ann: true)}
    )

    encoded = Turbopuffer::Vectors.encode_write_params(params)

    assert_equal([{id: 1, vector: "AACAPwAAAEA=", image: "AACAPw=="}], encoded[:upsert_rows])
    assert_equal({id: [2], vector: ["AACAPwAAAEA="]}, encoded[:upsert_columns])
    assert_equal([1.0, 2.0], params.upsert_rows.first.vector)
    assert_equal([[1.0, 2.0]], params.upsert_columns.vector)
  end

  def test_does_not_mutate_params
    row = {id: 1, vector: [1.0, 2.0]}
    rows = [row]
    columns = {id: [2], vector: [[3.0, 4.0]]}
    params = {upsert_rows: rows, upsert_columns: columns}
    snapshot = Marshal.load(Marshal.dump(params))

    encoded = Turbopuffer::Vectors.encode_write_params(params)

    assert_equal(snapshot, params)
    assert_same(rows, params[:upsert_rows])
    assert_same(row, rows.first)
    assert_same(columns, params[:upsert_columns])
    refute_same(params, encoded)
  end

  def test_is_idempotent
    params = {
      upsert_rows: [{id: 1, vector: [1.0, 2.0]}],
      upsert_columns: {id: [2], vector: [[3.0, 4.0]]}
    }

    once = Turbopuffer::Vectors.encode_write_params(params)
    twice = Turbopuffer::Vectors.encode_write_params(once)

    assert_same(once, twice)
  end

  def test_leaves_invalid_vectors_alone
    params = {upsert_rows: [{id: 1, vector: [1.0, nil]}, {id: 2, vector: [1.0, "a"]}]}
    assert_same(params, Turbopuffer::Vectors.encode_write_params(params))
  end

  def test_leaves_other_params_alone
    assert_same(:nope, Turbopuffer::Vectors.encode_write_params(:nope))
    params = {deletes: [1, 2], request_options: {max_retries: 0}}
    assert_same(params, Turbopuffer::Vectors.encode_write_params(params))
  end

  def test_writes_send_base64_vectors
    unless Turbopuffer::Resources::Namespaces.private_method_defined?(:before_send, false)
      skip("this SDK was generated without the `before_send` hook")
    end

    WebMock.enable!
    stub_request(:post, "http://localhost/v2/namespaces/ns").to_return_json(
      status: 200,
      body: {
        billing: {billable_logical_bytes_written: 0},
        message: "OK",
        rows_affected: 1
      }
    )
    client = Turbopuffer::Client.new(base_url: "http://localhost", api_key: "tpuf_A1...", max_retries: 0)
    rows = [{id: 1, vector: [1.0, 2.0], image: [3.0, 4.0]}]

    client.namespace("ns").write(
      upsert_rows: rows,
      patch_rows: [{id: 2, vector: [1.0, 2.0]}],
      schema: {image: {type: "[2]f32", ann: true}}
    )
    # Other methods aren't hooked.
    stub_request(:post, "http://localhost/v2/namespaces/ns/query").to_return_json(
      status: 200,
      body: {billing: {billable_logical_bytes_queried: 0, billable_logical_bytes_returned: 0}, performance: {}}
    )
    client.namespace("ns").query(rank_by: ["vector", "ANN", [1.0, 2.0]], top_k: 1)

    assert_requested(:post, "http://localhost/v2/namespaces/ns") do |request|
      assert_equal(
        {
          "upsert_rows" => [{"id" => 1, "vector" => "AACAPwAAAEA=", "image" => "AABAQAAAgEA="}],
          "patch_rows" => [{"id" => 2, "vector" => [1.0, 2.0]}],
          "schema" => {"image" => {"type" => "[2]f32", "ann" => true}}
        },
        JSON.parse(request.body)
      )
    end
    assert_requested(:post, "http://localhost/v2/namespaces/ns/query") do |request|
      assert_equal(["vector", "ANN", [1.0, 2.0]], JSON.parse(request.body).fetch("rank_by"))
    end
    assert_equal([{id: 1, vector: [1.0, 2.0], image: [3.0, 4.0]}], rows)
  ensure
    WebMock.reset!
    WebMock.disable!
  end
end
