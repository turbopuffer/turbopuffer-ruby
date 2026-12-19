# frozen_string_literal: true

require_relative "../test_helper"

class Turbopuffer::Test::Resources::NamespacesTest < Turbopuffer::Test::ResourceTest
  def test_branch_from_required_params
    skip("Mock server tests are disabled")

    response =
      @turbopuffer.namespaces.branch_from(namespace: "namespace", source_namespace: "source_namespace")

    assert_pattern do
      response => Turbopuffer::Models::NamespaceBranchFromResponse
    end

    assert_pattern do
      response => {
        billing: Turbopuffer::WriteBilling,
        message: String,
        rows_affected: Integer,
        status: Symbol,
        deleted_ids: ^(Turbopuffer::Internal::Type::ArrayOf[union: Turbopuffer::ID]) | nil,
        patched_ids: ^(Turbopuffer::Internal::Type::ArrayOf[union: Turbopuffer::ID]) | nil,
        performance: Turbopuffer::WritePerformance | nil,
        rows_deleted: Integer | nil,
        rows_patched: Integer | nil,
        rows_remaining: Turbopuffer::Internal::Type::Boolean | nil,
        rows_upserted: Integer | nil,
        upserted_ids: ^(Turbopuffer::Internal::Type::ArrayOf[union: Turbopuffer::ID]) | nil
      }
    end
  end

  def test_copy_from_required_params
    skip("Mock server tests are disabled")

    response =
      @turbopuffer.namespaces.copy_from(namespace: "namespace", source_namespace: "source_namespace")

    assert_pattern do
      response => Turbopuffer::Models::NamespaceCopyFromResponse
    end

    assert_pattern do
      response => {
        billing: Turbopuffer::WriteBilling,
        message: String,
        rows_affected: Integer,
        status: Symbol,
        deleted_ids: ^(Turbopuffer::Internal::Type::ArrayOf[union: Turbopuffer::ID]) | nil,
        patched_ids: ^(Turbopuffer::Internal::Type::ArrayOf[union: Turbopuffer::ID]) | nil,
        performance: Turbopuffer::WritePerformance | nil,
        rows_deleted: Integer | nil,
        rows_patched: Integer | nil,
        rows_remaining: Turbopuffer::Internal::Type::Boolean | nil,
        rows_upserted: Integer | nil,
        upserted_ids: ^(Turbopuffer::Internal::Type::ArrayOf[union: Turbopuffer::ID]) | nil
      }
    end
  end

  def test_delete_all_required_params
    skip("Mock server tests are disabled")

    response = @turbopuffer.namespaces.delete_all(namespace: "namespace")

    assert_pattern do
      response => Turbopuffer::Models::NamespaceDeleteAllResponse
    end

    assert_pattern do
      response => {
        status: Symbol
      }
    end
  end

  def test_explain_query_required_params
    skip("Mock server tests are disabled")

    response = @turbopuffer.namespaces.explain_query(namespace: "namespace")

    assert_pattern do
      response => Turbopuffer::Models::NamespaceExplainQueryResponse
    end

    assert_pattern do
      response => {
        plan_text: String | nil
      }
    end
  end

  def test_hint_cache_warm_required_params
    skip("Mock server tests are disabled")

    response = @turbopuffer.namespaces.hint_cache_warm(namespace: "namespace")

    assert_pattern do
      response => Turbopuffer::Models::NamespaceHintCacheWarmResponse
    end

    assert_pattern do
      response => {
        status: Symbol,
        message: String | nil
      }
    end
  end

  def test_metadata_required_params
    skip("Mock server tests are disabled")

    response = @turbopuffer.namespaces.metadata(namespace: "namespace")

    assert_pattern do
      response => Turbopuffer::NamespaceMetadata
    end

    assert_pattern do
      response => {
        approx_logical_bytes: Integer,
        approx_row_count: Integer,
        created_at: Time,
        encryption: Turbopuffer::Encryption,
        index: Turbopuffer::NamespaceMetadata::Index,
        schema: ^(Turbopuffer::Internal::Type::HashOf[Turbopuffer::AttributeSchemaConfig]),
        updated_at: Time,
        last_write_at: Time | nil,
        pinning: Turbopuffer::NamespaceMetadata::Pinning | nil,
        read_only: Turbopuffer::Internal::Type::Boolean | nil,
        sharding: Turbopuffer::ShardingConfig | nil
      }
    end
  end

  def test_multi_query_required_params
    skip("Mock server tests are disabled")

    response = @turbopuffer.namespaces.multi_query(namespace: "namespace", queries: [{}])

    assert_pattern do
      response => Turbopuffer::Models::NamespaceMultiQueryResponse
    end

    assert_pattern do
      response => {
        billing: Turbopuffer::QueryBilling,
        performance: Turbopuffer::QueryPerformance,
        results: ^(Turbopuffer::Internal::Type::ArrayOf[Turbopuffer::Models::NamespaceMultiQueryResponse::Result])
      }
    end
  end

  def test_operation_required_params
    skip("Mock server tests are disabled")

    response = @turbopuffer.namespaces.operation("token", namespace: "namespace")

    assert_pattern do
      response => Turbopuffer::Operation
    end

    assert_pattern do
      response => {
        token: String,
        status: Turbopuffer::Operation::Status,
        type: String,
        finish_time: Time | nil,
        progress: String | nil,
        progress_percent: Float | nil,
        result: Turbopuffer::OperationResult | nil,
        start_time: Time | nil
      }
    end
  end

  def test_operations_required_params
    skip("Mock server tests are disabled")

    response = @turbopuffer.namespaces.operations(namespace: "namespace")

    assert_pattern do
      response => Turbopuffer::Internal::OperationPage
    end

    row = response.to_enum.first
    return if row.nil?

    assert_pattern do
      row => Turbopuffer::Operation
    end

    assert_pattern do
      row => {
        token: String,
        status: Turbopuffer::Operation::Status,
        type: String,
        finish_time: Time | nil,
        progress: String | nil,
        progress_percent: Float | nil,
        result: Turbopuffer::OperationResult | nil,
        start_time: Time | nil
      }
    end
  end

  def test_poll_copy_from_required_params
    skip("Mock server tests are disabled")

    response = @turbopuffer.namespaces.poll_copy_from("token", namespace: "namespace")

    assert_pattern do
      response => Turbopuffer::CopyFromNamespaceOperation
    end

    assert_pattern do
      case response
      in Turbopuffer::CopyFromNamespaceOperation::Running
      in Turbopuffer::CopyFromNamespaceOperation::Finished
      end
    end

    assert_pattern do
      case response
      in {
        status: :running,
        start_time: Time,
        token: String | nil,
        progress: String | nil,
        progress_percent: Float | nil,
        type: String | nil
      }
      in {
        status: :finished,
        finish_time: Time,
        result: Turbopuffer::CopyFromNamespaceOperationResult,
        start_time: Time,
        token: String | nil,
        type: String | nil
      }
      end
    end
  end

  def test_query_required_params
    skip("Mock server tests are disabled")

    response = @turbopuffer.namespaces.query(namespace: "namespace")

    assert_pattern do
      response => Turbopuffer::Models::NamespaceQueryResponse
    end

    assert_pattern do
      response => {
        billing: Turbopuffer::QueryBilling,
        performance: Turbopuffer::QueryPerformance,
        aggregation_groups: ^(Turbopuffer::Internal::Type::ArrayOf[Turbopuffer::Internal::Type::HashOf[Turbopuffer::Internal::Type::Unknown]]) | nil,
        aggregations: ^(Turbopuffer::Internal::Type::HashOf[Turbopuffer::Internal::Type::Unknown]) | nil,
        rows: ^(Turbopuffer::Internal::Type::ArrayOf[Turbopuffer::Row]) | nil
      }
    end
  end

  def test_recall_required_params
    skip("Mock server tests are disabled")

    response = @turbopuffer.namespaces.recall(namespace: "namespace")

    assert_pattern do
      response => Turbopuffer::Models::NamespaceRecallResponse
    end

    assert_pattern do
      response => {
        avg_ann_count: Float,
        avg_exhaustive_count: Float,
        avg_recall: Float,
        ground_truth: ^(Turbopuffer::Internal::Type::ArrayOf[Turbopuffer::Models::NamespaceRecallResponse::GroundTruth]) | nil
      }
    end
  end

  def test_schema_required_params
    skip("Mock server tests are disabled")

    response = @turbopuffer.namespaces.schema(namespace: "namespace")

    assert_pattern do
      response => ^(Turbopuffer::Internal::Type::HashOf[Turbopuffer::AttributeSchemaConfig])
    end
  end

  def test_start_copy_from_required_params
    skip("Mock server tests are disabled")

    response =
      @turbopuffer.namespaces.start_copy_from(namespace: "namespace", source_namespace: "source_namespace")

    assert_pattern do
      response => Turbopuffer::Models::NamespaceStartCopyFromResponse
    end

    assert_pattern do
      response => {
        token: String
      }
    end
  end

  def test_update_metadata_required_params
    skip("Mock server tests are disabled")

    response = @turbopuffer.namespaces.update_metadata(namespace: "namespace")

    assert_pattern do
      response => Turbopuffer::NamespaceMetadata
    end

    assert_pattern do
      response => {
        approx_logical_bytes: Integer,
        approx_row_count: Integer,
        created_at: Time,
        encryption: Turbopuffer::Encryption,
        index: Turbopuffer::NamespaceMetadata::Index,
        schema: ^(Turbopuffer::Internal::Type::HashOf[Turbopuffer::AttributeSchemaConfig]),
        updated_at: Time,
        last_write_at: Time | nil,
        pinning: Turbopuffer::NamespaceMetadata::Pinning | nil,
        read_only: Turbopuffer::Internal::Type::Boolean | nil,
        sharding: Turbopuffer::ShardingConfig | nil
      }
    end
  end

  def test_update_schema_required_params
    skip("Mock server tests are disabled")

    response = @turbopuffer.namespaces.update_schema(namespace: "namespace")

    assert_pattern do
      response => ^(Turbopuffer::Internal::Type::HashOf[Turbopuffer::AttributeSchemaConfig])
    end
  end

  def test_write_required_params
    skip("Mock server tests are disabled")

    response = @turbopuffer.namespaces.write(namespace: "namespace")

    assert_pattern do
      response => Turbopuffer::Models::NamespaceWriteResponse
    end

    assert_pattern do
      response => {
        billing: Turbopuffer::WriteBilling,
        message: String,
        rows_affected: Integer,
        status: Symbol,
        deleted_ids: ^(Turbopuffer::Internal::Type::ArrayOf[union: Turbopuffer::ID]) | nil,
        patched_ids: ^(Turbopuffer::Internal::Type::ArrayOf[union: Turbopuffer::ID]) | nil,
        performance: Turbopuffer::WritePerformance | nil,
        rows_deleted: Integer | nil,
        rows_patched: Integer | nil,
        rows_remaining: Turbopuffer::Internal::Type::Boolean | nil,
        rows_upserted: Integer | nil,
        upserted_ids: ^(Turbopuffer::Internal::Type::ArrayOf[union: Turbopuffer::ID]) | nil
      }
    end
  end
end
