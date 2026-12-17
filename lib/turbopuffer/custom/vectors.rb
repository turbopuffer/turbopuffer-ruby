# frozen_string_literal: true

module Turbopuffer
  # Encodes and decodes vectors as base64.
  #
  # Writes send each upserted vector as base64 of its elements as little-endian 32-bit
  # floats instead of as a JSON array of numbers. That's about a quarter of the size,
  # and much faster to serialize and for the API to parse. The API takes this encoding
  # for every vector type, including `f16` and `i8` ones.
  #
  # Queries return vectors as arrays of numbers, unless they're made with
  # `vector_encoding: "base64"`, in which case the API encodes each vector's elements in
  # its own type (see {.decode}).
  module Vectors
    # The element types that {.decode} takes, and the number of bytes in each element.
    DTYPE_SIZES = {f32: 4, f16: 2, i8: 1}.freeze

    class << self
      # Encodes a vector as standard, padded base64 of its elements as little-endian
      # 32-bit floats, the encoding writes send.
      #
      # @example
      #   Turbopuffer::Vectors.encode([0.5, -1.25, 3.0]) # => "AAAAPwAAoL8AAEBA"
      #
      # @param floats [Array<Numeric>]
      #
      # @return [String]
      def encode(floats) = [floats.pack("e*")].pack("m0")

      # Decodes a vector from a query response.
      #
      # A query made with `vector_encoding: "base64"` returns each vector as base64 of its
      # elements in the vector's own type, so pass `dtype:` for vectors that aren't `f32`,
      # e.g. `:f16` for a `[768]f16` attribute. Arrays of numbers, which queries return
      # otherwise, are returned as they are.
      #
      # @example
      #   result = namespace.query(rank_by: ..., vector_encoding: "base64", include_attributes: ["vector"])
      #   result.rows.map { Turbopuffer::Vectors.decode(_1.vector) }
      #
      # @param value [String, Array<Numeric>] A base64 string, or an array of numbers.
      # @param dtype [Symbol, String] The type of the vector's elements: `:f32`, `:f16`, or `:i8`.
      #
      # @raise [ArgumentError] If `value` isn't valid base64 of a whole number of elements, or
      #   `dtype` isn't a known type.
      # @return [Array<Float>, Array<Integer>] Floats, or integers for `:i8`.
      def decode(value, dtype: :f32)
        dtype = dtype.to_sym
        size = DTYPE_SIZES.fetch(dtype) do
          raise ArgumentError.new("unknown vector dtype #{dtype.inspect}, expected one of #{DTYPE_SIZES.keys}")
        end
        return value if value.is_a?(Array)

        bytes = value.to_str.unpack1("m0")
        unless (bytes.bytesize % size).zero?
          raise ArgumentError.new("#{bytes.bytesize} bytes isn't a whole number of #{dtype} elements")
        end

        case dtype
        in :f32 then bytes.unpack("e*")
        in :f16 then bytes.unpack("v*").map { half_to_float(_1) }
        in :i8 then bytes.unpack("c*")
        end
      end

      # @api private
      #
      # Encodes the vectors that a write upserts: the `vector` attribute, and any other
      # attribute that the write's `schema` gives an ANN index, except vector arrays (types
      # starting with `[]`), which don't take base64 yet. Patches aren't encoded, since the
      # API doesn't let them change vectors.
      #
      # Returns `params` itself if there's nothing to encode, and otherwise copies whatever
      # it changes, so that the caller's hashes and arrays are never mutated. Vectors that
      # aren't non-empty arrays of numbers, like ones already encoded on an earlier attempt,
      # are left as they are.
      #
      # @param params [Hash{Symbol, String=>Object}, Turbopuffer::Internal::Type::BaseModel]
      #
      # @return [Object]
      def encode_write_params(params)
        hash = Turbopuffer::Internal::Util.coerce_hash(params)
        return params unless hash.is_a?(Hash)

        names = vector_attributes(lookup(hash, :schema)&.last)
        changes = {}

        key, rows = lookup(hash, :upsert_rows)
        if rows.is_a?(Array)
          encoded = rows.map { encode_row(_1, names) }
          changes[key] = encoded unless encoded.each_with_index.all? { |row, i| row.equal?(rows[i]) }
        end

        key, columns = lookup(hash, :upsert_columns)
        unless columns.nil?
          encoded = encode_columns(columns, names)
          changes[key] = encoded unless encoded.equal?(columns)
        end

        changes.empty? ? params : hash.merge(changes)
      end

      private

      # @param hash [Hash]
      # @param name [Symbol]
      #
      # @return [Array(Object, Object), nil] The key that `name` is under, as a symbol or a
      #   string, and its value.
      def lookup(hash, name)
        if hash.key?(name)
          [name, hash[name]]
        elsif hash.key?(name.to_s)
          [name.to_s, hash[name.to_s]]
        end
      end

      # @param schema [Object]
      #
      # @return [Array<Symbol>]
      def vector_attributes(schema)
        names = [:vector]
        schema = Turbopuffer::Internal::Util.coerce_hash(schema)
        return names unless schema.is_a?(Hash)

        schema.each do |name, config|
          config = Turbopuffer::Internal::Util.coerce_hash(config)
          next unless config.is_a?(Hash)
          next unless lookup(config, :ann)&.last
          next if lookup(config, :type)&.last.to_s.start_with?("[]")

          names << name.to_sym
        end
        names.uniq
      end

      # @param row [Object]
      # @param names [Array<Symbol>]
      #
      # @return [Object]
      def encode_row(row, names)
        attributes = Turbopuffer::Internal::Util.coerce_hash(row)
        return row unless attributes.is_a?(Hash)

        changes = {}
        names.each do |name|
          key, value = lookup(attributes, name)
          next unless key

          encoded = encode_vector(value)
          changes[key] = encoded unless encoded.equal?(value)
        end
        changes.empty? ? row : attributes.merge(changes)
      end

      # @param columns [Object]
      # @param names [Array<Symbol>]
      #
      # @return [Object]
      def encode_columns(columns, names)
        attributes = Turbopuffer::Internal::Util.coerce_hash(columns)
        return columns unless attributes.is_a?(Hash)

        changes = {}
        names.each do |name|
          key, values = lookup(attributes, name)
          # A column that isn't an array of vectors, like a single `vector` with every
          # document's elements back to back, is left as numbers.
          next unless key && values.is_a?(Array)

          encoded = values.map { encode_vector(_1) }
          changes[key] = encoded unless encoded.each_with_index.all? { |value, i| value.equal?(values[i]) }
        end
        changes.empty? ? columns : attributes.merge(changes)
      end

      # Encodes a vector that's a non-empty array of numbers, and returns anything else,
      # like `nil` or an already encoded string, as it is.
      #
      # @param value [Object]
      #
      # @return [Object]
      def encode_vector(value)
        return value unless value.is_a?(Array) && value.first.is_a?(Numeric)

        encode(value)
      rescue TypeError, RangeError
        # Not every element is a number, so let the API reject it as it is.
        value
      end

      # @param bits [Integer] An IEEE 754 half-precision float's bits.
      #
      # @return [Float]
      def half_to_float(bits)
        sign = bits[15].zero? ? 1.0 : -1.0
        exponent = (bits >> 10) & 0x1f
        fraction = bits & 0x3ff
        case exponent
        in 0 then sign * fraction * (2.0**-24)
        in 0x1f then fraction.zero? ? sign * Float::INFINITY : Float::NAN
        else sign * (1 + (fraction / 1024.0)) * (2.0**(exponent - 15))
        end
      end
    end

    # @api private
    #
    # Hooks namespace writes (see `before_send` in `Turbopuffer::Resources::Namespaces`) to
    # encode their vectors before they're serialized. Encoding them first means
    # serializing walks one string per vector instead of every element.
    module EncodeWrites
      private def before_send(method_name, params)
        params = Turbopuffer::Vectors.encode_write_params(params) if method_name == :write
        super
      end
    end

    Turbopuffer::Resources::Namespaces.prepend(EncodeWrites)
  end
end
