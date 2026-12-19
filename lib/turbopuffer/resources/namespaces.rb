# frozen_string_literal: true

module Turbopuffer
  module Resources
    class Namespaces
      # Create an instant, copy-on-write clone of a namespace. See
      # https://turbopuffer.com/docs/branching.
      #
      # @overload branch_from(source_namespace:, namespace: nil, request_options: {})
      #
      # @param source_namespace [String] Body param: The namespace to create an instant, copy-on-write clone of.
      #
      # @param namespace [String] Path param: The name of the namespace.
      #
      # @param request_options [Turbopuffer::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Turbopuffer::Models::NamespaceBranchFromResponse]
      #
      # @see Turbopuffer::Models::NamespaceBranchFromParams
      def branch_from(params)
        params = before_send(:branch_from, params)
        parsed, options = Turbopuffer::NamespaceBranchFromParams.dump_request(params)
        namespace =
          parsed.delete(:namespace) do
            @client.default_namespace
          end
        @client.request(
          method: :post,
          path: ["v2/namespaces/%1$s?stainless_overload=branchFrom", namespace],
          body: {branch_from_namespace: parsed},
          model: Turbopuffer::Models::NamespaceBranchFromResponse,
          options: options
        )
      end

      # Request cancellation of an asynchronous copy. Only `copy_from_namespace`
      # supports cancellation currently. Requires write access to the destination
      # namespace. Poll with the same token to check the outcome. A cancelled copy has
      # `result.error.status_code` set to 410. The copy can still succeed if it finishes
      # before cancellation takes effect. Cancellation does not undo committed writes or
      # their charges.
      #
      # @overload cancel_copy_from(token, namespace: nil, request_options: {})
      #
      # @param token [String] The operation token obtained when starting the copy.
      #
      # @param namespace [String] The name of the namespace.
      #
      # @param request_options [Turbopuffer::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Turbopuffer::Models::OperationCancellation::Accepted, Turbopuffer::Models::OperationCancellation::Finished]
      #
      # @see Turbopuffer::Models::NamespaceCancelCopyFromParams
      def cancel_copy_from(token, params = {})
        parsed, options = Turbopuffer::NamespaceCancelCopyFromParams.dump_request(params)
        namespace =
          parsed.delete(:namespace) do
            @client.default_namespace
          end
        @client.request(
          method: :delete,
          path: ["v1/namespaces/%1$s/operations/%2$s?stainless_overload=cancelCopyFrom", namespace, token],
          model: Turbopuffer::OperationCancellation,
          options: options
        )
      end

      # Request cancellation of an asynchronous operation. Requires write access to the
      # namespace. Currently, only `copy_from_namespace` supports cancellation. Other
      # operation types return HTTP 400. The operation can finish before cancellation
      # takes effect. Poll with the same token until `status` is `finished`. If the
      # operation was cancelled, `result.error.status_code` is 410. Cancellation does
      # not undo committed writes or their charges. See
      # https://turbopuffer.com/docs/api-overview#cancelling-an-operation.
      #
      # @overload cancel_operation(token, namespace: nil, request_options: {})
      #
      # @param token [String] The token identifying the operation to cancel.
      #
      # @param namespace [String] The name of the namespace.
      #
      # @param request_options [Turbopuffer::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Turbopuffer::Models::OperationCancellation::Accepted, Turbopuffer::Models::OperationCancellation::Finished]
      #
      # @see Turbopuffer::Models::NamespaceCancelOperationParams
      def cancel_operation(token, params = {})
        parsed, options = Turbopuffer::NamespaceCancelOperationParams.dump_request(params)
        namespace =
          parsed.delete(:namespace) do
            @client.default_namespace
          end
        @client.request(
          method: :delete,
          path: ["v1/namespaces/%1$s/operations/%2$s", namespace, token],
          model: Turbopuffer::OperationCancellation,
          options: options
        )
      end

      # Some parameter documentations has been truncated, see
      # {Turbopuffer::Models::NamespaceCopyFromParams} for more details.
      #
      # Copy all documents from another namespace into this one. See
      # https://turbopuffer.com/docs/write#param-copy_from_namespace.
      #
      # @overload copy_from(source_namespace:, namespace: nil, dest_encryption: nil, source_api_key: nil, source_region: nil, request_options: {})
      #
      # @param source_namespace [String] Body param: The namespace to copy documents from.
      #
      # @param namespace [String] Path param: The name of the namespace.
      #
      # @param dest_encryption [Turbopuffer::Models::Encryption::CustomerManaged, Turbopuffer::Models::Encryption::Default] Body param: (Optional) The encryption configuration for the destination namespac
      #
      # @param source_api_key [String] Body param: (Optional) An API key for the organization containing the source nam
      #
      # @param source_region [String] Body param: (Optional) The region of the source namespace, e.g. `aws-us-east-1`.
      #
      # @param request_options [Turbopuffer::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Turbopuffer::Models::NamespaceCopyFromResponse]
      #
      # @see Turbopuffer::Models::NamespaceCopyFromParams
      def copy_from(params)
        params = before_send(:copy_from, params)
        parsed, options = Turbopuffer::NamespaceCopyFromParams.dump_request(params)
        namespace =
          parsed.delete(:namespace) do
            @client.default_namespace
          end
        @client.request(
          method: :post,
          path: ["v2/namespaces/%1$s?stainless_overload=copyFrom", namespace],
          body: {copy_from_namespace: parsed},
          model: Turbopuffer::Models::NamespaceCopyFromResponse,
          options: options
        )
      end

      # Delete a namespace and all of its documents. This can't be undone. See
      # https://turbopuffer.com/docs/delete-namespace.
      #
      # @overload delete_all(namespace: nil, request_options: {})
      #
      # @param namespace [String] The name of the namespace.
      #
      # @param request_options [Turbopuffer::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Turbopuffer::Models::NamespaceDeleteAllResponse]
      #
      # @see Turbopuffer::Models::NamespaceDeleteAllParams
      def delete_all(params = {})
        parsed, options = Turbopuffer::NamespaceDeleteAllParams.dump_request(params)
        namespace =
          parsed.delete(:namespace) do
            @client.default_namespace
          end
        @client.request(
          method: :delete,
          path: ["v2/namespaces/%1$s", namespace],
          model: Turbopuffer::Models::NamespaceDeleteAllResponse,
          options: options
        )
      end

      # Some parameter documentations has been truncated, see
      # {Turbopuffer::Models::NamespaceExplainQueryParams} for more details.
      #
      # Explain a query plan.
      #
      # @overload explain_query(namespace: nil, aggregate_by: nil, compute_attributes: nil, consistency: nil, distance_metric: nil, exclude_attributes: nil, filters: nil, group_by: nil, include_attributes: nil, limit: nil, offset: nil, rank_by: nil, top_k: nil, vector_encoding: nil, request_options: {})
      #
      # @param namespace [String] Path param: The name of the namespace.
      #
      # @param aggregate_by [Hash{Symbol=>Object}] Body param: Aggregations to compute over all documents in the namespace that mat
      #
      # @param compute_attributes [Hash{Symbol=>Object}] Body param: Computes additional values on documents returned by a query. Each ke
      #
      # @param consistency [Turbopuffer::Models::NamespaceExplainQueryParams::Consistency::Strong, Turbopuffer::Models::NamespaceExplainQueryParams::Consistency::Eventual] Body param: The consistency level for a query.
      #
      # @param distance_metric [Symbol, Turbopuffer::Models::DistanceMetric] Body param: A function used to calculate vector similarity.
      #
      # @param exclude_attributes [Array<String>] Body param: List of attribute names to exclude from the response. All other attr
      #
      # @param filters [Object] Body param: Exact filters for attributes to refine search results for. Think of
      #
      # @param group_by [Array<Object>] Body param: Groups documents by the specified attributes (the "group key") befor
      #
      # @param include_attributes [Boolean, Array<String>] Body param: Whether to include attributes in the response.
      #
      # @param limit [Integer, Turbopuffer::Models::Limit] Body param: Limits the documents returned. Either a total, or an object that can
      #
      # @param offset [Integer] Body param: Number of documents to skip before returning results. Supported only
      #
      # @param rank_by [Object] Body param: How to rank the documents in the namespace.
      #
      # @param top_k [Integer] Body param: Alias for `limit.total`. The number of results to return.
      #
      # @param vector_encoding [Symbol, Turbopuffer::Models::VectorEncoding] Body param: The encoding to use for vectors in the response. Defaults to `float`
      #
      # @param request_options [Turbopuffer::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Turbopuffer::Models::NamespaceExplainQueryResponse]
      #
      # @see Turbopuffer::Models::NamespaceExplainQueryParams
      def explain_query(params = {})
        params = before_send(:explain_query, params)
        parsed, options = Turbopuffer::NamespaceExplainQueryParams.dump_request(params)
        namespace =
          parsed.delete(:namespace) do
            @client.default_namespace
          end
        @client.request(
          method: :post,
          path: ["v2/namespaces/%1$s/explain_query", namespace],
          body: parsed,
          model: Turbopuffer::Models::NamespaceExplainQueryResponse,
          options: options
        )
      end

      # Signal turbopuffer to prepare for low-latency requests. See
      # https://turbopuffer.com/docs/warm-cache.
      #
      # @overload hint_cache_warm(namespace: nil, request_options: {})
      #
      # @param namespace [String] The name of the namespace.
      #
      # @param request_options [Turbopuffer::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Turbopuffer::Models::NamespaceHintCacheWarmResponse]
      #
      # @see Turbopuffer::Models::NamespaceHintCacheWarmParams
      def hint_cache_warm(params = {})
        parsed, options = Turbopuffer::NamespaceHintCacheWarmParams.dump_request(params)
        namespace =
          parsed.delete(:namespace) do
            @client.default_namespace
          end
        @client.request(
          method: :get,
          path: ["v1/namespaces/%1$s/hint_cache_warm", namespace],
          model: Turbopuffer::Models::NamespaceHintCacheWarmResponse,
          options: options
        )
      end

      # Get metadata about a namespace. See https://turbopuffer.com/docs/metadata.
      #
      # @overload metadata(namespace: nil, request_options: {})
      #
      # @param namespace [String] The name of the namespace.
      #
      # @param request_options [Turbopuffer::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Turbopuffer::Models::NamespaceMetadata]
      #
      # @see Turbopuffer::Models::NamespaceMetadataParams
      def metadata(params = {})
        parsed, options = Turbopuffer::NamespaceMetadataParams.dump_request(params)
        namespace =
          parsed.delete(:namespace) do
            @client.default_namespace
          end
        @client.request(
          method: :get,
          path: ["v2/namespaces/%1$s/metadata", namespace],
          model: Turbopuffer::NamespaceMetadata,
          options: options
        )
      end

      # Some parameter documentations has been truncated, see
      # {Turbopuffer::Models::NamespaceMultiQueryParams} for more details.
      #
      # Run multiple queries against a namespace concurrently, such as for a hybrid
      # search. Returns each query's results separately, or a single combined list when
      # `rerank_by` is set. See https://turbopuffer.com/docs/query#multi-queries.
      #
      # @overload multi_query(queries:, namespace: nil, consistency: nil, limit: nil, offset: nil, rerank_by: nil, vector_encoding: nil, request_options: {})
      #
      # @param queries [Array<Turbopuffer::Models::NamespaceMultiQueryParams::Query>] Body param: The queries to run. Each query has the same parameters as a single q
      #
      # @param namespace [String] Path param: The name of the namespace.
      #
      # @param consistency [Turbopuffer::Models::NamespaceMultiQueryParams::Consistency::Strong, Turbopuffer::Models::NamespaceMultiQueryParams::Consistency::Eventual] Body param: The consistency level for a query.
      #
      # @param limit [Integer, Turbopuffer::Models::RerankLimit] Body param: Limits the total number of reranked documents returned.
      #
      # @param offset [Integer] Body param: Number of reranked documents to skip before returning results. Requi
      #
      # @param rerank_by [Object] Body param: How to combine the rows returned by each sub-query into a single ran
      #
      # @param vector_encoding [Symbol, Turbopuffer::Models::VectorEncoding] Body param: The encoding to use for vectors in the response. Defaults to `float`
      #
      # @param request_options [Turbopuffer::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Turbopuffer::Models::NamespaceMultiQueryResponse]
      #
      # @see Turbopuffer::Models::NamespaceMultiQueryParams
      def multi_query(params)
        params = before_send(:multi_query, params)
        parsed, options = Turbopuffer::NamespaceMultiQueryParams.dump_request(params)
        namespace =
          parsed.delete(:namespace) do
            @client.default_namespace
          end
        @client.request(
          method: :post,
          path: ["v2/namespaces/%1$s/query?stainless_overload=multiQuery", namespace],
          body: parsed,
          model: Turbopuffer::Models::NamespaceMultiQueryResponse,
          options: options
        )
      end

      # Retrieve the current status of a copy operation. See
      # https://turbopuffer.com/docs/api-overview#asynchronous-requests.
      #
      # @overload poll_copy_from(token, namespace: nil, request_options: {})
      #
      # @param token [String] The operation token obtained when starting the copy.
      #
      # @param namespace [String] The name of the namespace.
      #
      # @param request_options [Turbopuffer::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Turbopuffer::Models::CopyFromNamespaceOperation::Running, Turbopuffer::Models::CopyFromNamespaceOperation::Finished]
      #
      # @see Turbopuffer::Models::NamespacePollCopyFromParams
      def poll_copy_from(token, params = {})
        parsed, options = Turbopuffer::NamespacePollCopyFromParams.dump_request(params)
        namespace =
          parsed.delete(:namespace) do
            @client.default_namespace
          end
        @client.request(
          method: :get,
          path: ["v1/namespaces/%1$s/operations/%2$s?stainless_overload=pollCopyFrom", namespace, token],
          model: Turbopuffer::CopyFromNamespaceOperation,
          options: options
        )
      end

      # Some parameter documentations has been truncated, see
      # {Turbopuffer::Models::NamespaceQueryParams} for more details.
      #
      # Query, filter, full-text search and vector search documents. See
      # https://turbopuffer.com/docs/query.
      #
      # @overload query(namespace: nil, aggregate_by: nil, compute_attributes: nil, consistency: nil, distance_metric: nil, exclude_attributes: nil, filters: nil, group_by: nil, include_attributes: nil, limit: nil, offset: nil, rank_by: nil, rerank_by: nil, top_k: nil, vector_encoding: nil, request_options: {})
      #
      # @param namespace [String] Path param: The name of the namespace.
      #
      # @param aggregate_by [Hash{Symbol=>Object}] Body param: Aggregations to compute over all documents in the namespace that mat
      #
      # @param compute_attributes [Hash{Symbol=>Object}] Body param: Computes additional values on documents returned by a query. Each ke
      #
      # @param consistency [Turbopuffer::Models::NamespaceQueryParams::Consistency::Strong, Turbopuffer::Models::NamespaceQueryParams::Consistency::Eventual] Body param: The consistency level for a query.
      #
      # @param distance_metric [Symbol, Turbopuffer::Models::DistanceMetric] Body param: A function used to calculate vector similarity.
      #
      # @param exclude_attributes [Array<String>] Body param: List of attribute names to exclude from the response. All other attr
      #
      # @param filters [Object] Body param: Exact filters for attributes to refine search results for. Think of
      #
      # @param group_by [Array<Object>] Body param: Groups documents by the specified attributes (the "group key") befor
      #
      # @param include_attributes [Boolean, Array<String>] Body param: Whether to include attributes in the response.
      #
      # @param limit [Integer, Turbopuffer::Models::Limit] Body param: Limits the documents returned. Either a total, or an object that can
      #
      # @param offset [Integer] Body param: Number of documents to skip before returning results. Supported only
      #
      # @param rank_by [Object] Body param: How to rank the documents in the namespace.
      #
      # @param rerank_by [Turbopuffer::Models::RerankModelParams] Body param: Rerank retrieved candidates with a model.
      #
      # @param top_k [Integer] Body param: Alias for `limit.total`. The number of results to return.
      #
      # @param vector_encoding [Symbol, Turbopuffer::Models::VectorEncoding] Body param: The encoding to use for vectors in the response. Defaults to `float`
      #
      # @param request_options [Turbopuffer::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Turbopuffer::Models::NamespaceQueryResponse]
      #
      # @see Turbopuffer::Models::NamespaceQueryParams
      def query(params = {})
        params = before_send(:query, params)
        parsed, options = Turbopuffer::NamespaceQueryParams.dump_request(params)
        namespace =
          parsed.delete(:namespace) do
            @client.default_namespace
          end
        @client.request(
          method: :post,
          path: ["v2/namespaces/%1$s/query", namespace],
          body: parsed,
          model: Turbopuffer::Models::NamespaceQueryResponse,
          options: options
        )
      end

      # Some parameter documentations has been truncated, see
      # {Turbopuffer::Models::NamespaceRecallParams} for more details.
      #
      # Evaluate recall. Runs a sample of approximate nearest neighbor (ANN) searches
      # alongside exhaustive searches for the same query vectors, and reports how many
      # of the true nearest neighbors the ANN searches found. See
      # https://turbopuffer.com/docs/recall.
      #
      # @overload recall(namespace: nil, filters: nil, include_ground_truth: nil, num: nil, rank_by: nil, top_k: nil, request_options: {})
      #
      # @param namespace [String] Path param: The name of the namespace.
      #
      # @param filters [Object] Body param: Filter by attributes. Same syntax as the query endpoint.
      #
      # @param include_ground_truth [Boolean] Body param: Include ground truth data (query vectors and true nearest neighbors)
      #
      # @param num [Integer] Body param: The number of searches to run. Defaults to 25 when `rank_by` is omit
      #
      # @param rank_by [Object] Body param: The ranking function to evaluate recall for. If provided, `num` must
      #
      # @param top_k [Integer] Body param: Search for `top_k` nearest neighbors.
      #
      # @param request_options [Turbopuffer::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Turbopuffer::Models::NamespaceRecallResponse]
      #
      # @see Turbopuffer::Models::NamespaceRecallParams
      def recall(params = {})
        params = before_send(:recall, params)
        parsed, options = Turbopuffer::NamespaceRecallParams.dump_request(params)
        namespace =
          parsed.delete(:namespace) do
            @client.default_namespace
          end
        @client.request(
          method: :post,
          path: ["v1/namespaces/%1$s/_debug/recall", namespace],
          body: parsed,
          model: Turbopuffer::Models::NamespaceRecallResponse,
          options: options
        )
      end

      # Get namespace schema. See https://turbopuffer.com/docs/schema.
      #
      # @overload schema(namespace: nil, request_options: {})
      #
      # @param namespace [String] The name of the namespace.
      #
      # @param request_options [Turbopuffer::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Hash{Symbol=>Turbopuffer::Models::AttributeSchemaConfig}]
      #
      # @see Turbopuffer::Models::NamespaceSchemaParams
      def schema(params = {})
        parsed, options = Turbopuffer::NamespaceSchemaParams.dump_request(params)
        namespace =
          parsed.delete(:namespace) do
            @client.default_namespace
          end
        @client.request(
          method: :get,
          path: ["v1/namespaces/%1$s/schema", namespace],
          model: Turbopuffer::Internal::Type::HashOf[Turbopuffer::AttributeSchemaConfig],
          options: options
        )
      end

      # Some parameter documentations has been truncated, see
      # {Turbopuffer::Models::NamespaceStartCopyFromParams} for more details.
      #
      # Start copying all documents from another namespace into this one. Returns an
      # operation token without waiting for the copy to finish. Use the token to poll
      # for progress and the result or to request cancellation. See
      # https://turbopuffer.com/docs/api-overview#asynchronous-requests.
      #
      # @overload start_copy_from(source_namespace:, namespace: nil, dest_encryption: nil, source_api_key: nil, source_region: nil, request_options: {})
      #
      # @param source_namespace [String] Body param: The namespace to copy documents from.
      #
      # @param namespace [String] Path param: The name of the namespace.
      #
      # @param dest_encryption [Turbopuffer::Models::Encryption::CustomerManaged, Turbopuffer::Models::Encryption::Default] Body param: (Optional) The encryption configuration for the destination namespac
      #
      # @param source_api_key [String] Body param: (Optional) An API key for the organization containing the source nam
      #
      # @param source_region [String] Body param: (Optional) The region of the source namespace, e.g. `aws-us-east-1`.
      #
      # @param request_options [Turbopuffer::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Turbopuffer::Models::NamespaceStartCopyFromResponse]
      #
      # @see Turbopuffer::Models::NamespaceStartCopyFromParams
      def start_copy_from(params)
        params = before_send(:start_copy_from, params)
        parsed, options = Turbopuffer::NamespaceStartCopyFromParams.dump_request(params)
        namespace =
          parsed.delete(:namespace) do
            @client.default_namespace
          end
        @client.request(
          method: :post,
          path: ["v2/namespaces/%1$s/async?stainless_overload=startCopyFrom", namespace],
          body: {copy_from_namespace: parsed},
          model: Turbopuffer::Models::NamespaceStartCopyFromResponse,
          options: options
        )
      end

      # Some parameter documentations has been truncated, see
      # {Turbopuffer::Models::NamespaceUpdateMetadataParams} for more details.
      #
      # Update metadata configuration for a namespace. See
      # https://turbopuffer.com/docs/metadata#change-metadata.
      #
      # @overload update_metadata(namespace: nil, pinning: nil, read_only: nil, request_options: {})
      #
      # @param namespace [String] Path param: The name of the namespace.
      #
      # @param pinning [Boolean, Turbopuffer::Models::PinningConfig, nil] Body param: Configuration for namespace pinning.
      #
      # @param read_only [Boolean] Body param: Set to `true` to reject document and schema writes, or `false` to al
      #
      # @param request_options [Turbopuffer::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Turbopuffer::Models::NamespaceMetadata]
      #
      # @see Turbopuffer::Models::NamespaceUpdateMetadataParams
      def update_metadata(params = {})
        params = before_send(:update_metadata, params)
        parsed, options = Turbopuffer::NamespaceUpdateMetadataParams.dump_request(params)
        namespace =
          parsed.delete(:namespace) do
            @client.default_namespace
          end
        @client.request(
          method: :patch,
          path: ["v1/namespaces/%1$s/metadata", namespace],
          body: parsed,
          model: Turbopuffer::NamespaceMetadata,
          options: options
        )
      end

      # Update namespace schema. See
      # https://turbopuffer.com/docs/schema#change-the-schema.
      #
      # @overload update_schema(namespace: nil, schema: nil, request_options: {})
      #
      # @param namespace [String] Path param: The name of the namespace.
      #
      # @param schema [Hash{Symbol=>String, Turbopuffer::Models::AttributeSchemaConfig, Turbopuffer::Models::AttributeSchemaDrop}] Body param: The desired schema for the namespace.
      #
      # @param request_options [Turbopuffer::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Hash{Symbol=>Turbopuffer::Models::AttributeSchemaConfig}]
      #
      # @see Turbopuffer::Models::NamespaceUpdateSchemaParams
      def update_schema(params = {})
        params = before_send(:update_schema, params)
        parsed, options = Turbopuffer::NamespaceUpdateSchemaParams.dump_request(params)
        namespace =
          parsed.delete(:namespace) do
            @client.default_namespace
          end
        @client.request(
          method: :post,
          path: ["v1/namespaces/%1$s/schema", namespace],
          body: parsed[:schema],
          model: Turbopuffer::Internal::Type::HashOf[Turbopuffer::AttributeSchemaConfig],
          options: options
        )
      end

      # Some parameter documentations has been truncated, see
      # {Turbopuffer::Models::NamespaceWriteParams} for more details.
      #
      # Create, update, or delete documents. See https://turbopuffer.com/docs/write.
      #
      # @overload write(namespace: nil, branch_from_namespace: nil, copy_from_namespace: nil, create_namespace: nil, delete_by_filter: nil, delete_by_filter_allow_partial: nil, delete_condition: nil, deletes: nil, disable_backpressure: nil, distance_metric: nil, encryption: nil, patch_by_filter: nil, patch_by_filter_allow_partial: nil, patch_columns: nil, patch_condition: nil, patch_rows: nil, return_affected_ids: nil, schema: nil, sharding: nil, upsert_columns: nil, upsert_condition: nil, upsert_rows: nil, request_options: {})
      #
      # @param namespace [String] Path param: The name of the namespace.
      #
      # @param branch_from_namespace [String, Turbopuffer::Models::BranchFromNamespaceParams::BranchFromNamespaceConfig] Body param: Creates an instant, copy-on-write clone of another namespace. The de
      #
      # @param copy_from_namespace [String, Turbopuffer::Models::CopyFromNamespaceParams::CopyFromNamespaceConfig] Body param: Copies all documents from another namespace into this one. The desti
      #
      # @param create_namespace [Boolean] Body param: If `true`, ensures the namespace is created, even if the request wri
      #
      # @param delete_by_filter [Object] Body param: Deletes every document that matches this filter. Uses the same synta
      #
      # @param delete_by_filter_allow_partial [Boolean] Body param: If `true`, a `delete_by_filter` that matches more than the maximum n
      #
      # @param delete_condition [Object] Body param: A condition evaluated against the current value of each document tar
      #
      # @param deletes [Array<String, Integer>] Body param: The IDs of documents to delete.
      #
      # @param disable_backpressure [Boolean] Body param: Disables write throttling (HTTP 429 responses) when a namespace's un
      #
      # @param distance_metric [Symbol, Turbopuffer::Models::DistanceMetric] Body param: A function used to calculate vector similarity.
      #
      # @param encryption [Turbopuffer::Models::Encryption::CustomerManaged, Turbopuffer::Models::Encryption::Default] Body param: The encryption configuration for a namespace.
      #
      # @param patch_by_filter [Turbopuffer::Models::NamespaceWriteParams::PatchByFilter] Body param: Sets the attributes in `patch` on every document that matches `filte
      #
      # @param patch_by_filter_allow_partial [Boolean] Body param: If `true`, a `patch_by_filter` that matches more than the maximum nu
      #
      # @param patch_columns [Turbopuffer::Models::Columns] Body param: Documents to patch, in a columnar format. Like `upsert_columns`, but
      #
      # @param patch_condition [Object] Body param: A condition evaluated against the current value of each document tar
      #
      # @param patch_rows [Array<Turbopuffer::Models::Row>] Body param: Documents to patch, in a row-based format. Like `upsert_rows`, but o
      #
      # @param return_affected_ids [Boolean] Body param: If true, return the IDs of affected rows (deleted, patched, upserted
      #
      # @param schema [Hash{Symbol=>String, Turbopuffer::Models::AttributeSchemaConfig, Turbopuffer::Models::AttributeSchemaDrop}] Body param: The schema of the attributes attached to the documents.
      #
      # @param sharding [Turbopuffer::Models::ShardingConfig] Body param: Configuration for namespace sharding, which partitions a namespace's
      #
      # @param upsert_columns [Turbopuffer::Models::Columns] Body param: Documents to upsert, in a columnar format. Existing documents with m
      #
      # @param upsert_condition [Object] Body param: A condition evaluated against the current value of each document tar
      #
      # @param upsert_rows [Array<Turbopuffer::Models::Row>] Body param: Documents to upsert, in a row-based format. Each row has an `id` and
      #
      # @param request_options [Turbopuffer::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Turbopuffer::Models::NamespaceWriteResponse]
      #
      # @see Turbopuffer::Models::NamespaceWriteParams
      def write(params = {})
        params = before_send(:write, params)
        parsed, options = Turbopuffer::NamespaceWriteParams.dump_request(params)
        namespace =
          parsed.delete(:namespace) do
            @client.default_namespace
          end
        @client.request(
          method: :post,
          path: ["v2/namespaces/%1$s", namespace],
          body: parsed,
          model: Turbopuffer::Models::NamespaceWriteResponse,
          options: {max_retries: 6, **options}
        )
      end

      # @api private
      #
      # @param client [Turbopuffer::Client]
      def initialize(client:)
        @client = client
      end

      # @api private
      #
      # A hook that runs on a method's params just before they're serialized and sent,
      # so that hand-written code can change what's sent, e.g. to encode part of the
      # body more compactly. Each method of this class that sends a body calls it, and
      # sends the params it returns instead of the ones it was called with. By default,
      # it returns them as they are.
      #
      # Hand-written code hooks a class's methods by prepending a module that overrides
      # this method and calls `super`, from a file in `lib/turbopuffer/custom/`, which
      # is loaded after the generated code, so that no generated file needs editing. The
      # override must not mutate the params it's given, which belong to the caller, and
      # should pass them through as they are for methods it doesn't change.
      #
      # This is mainly for internal use by the SDK's own hand-written code, and isn't a
      # public contract. It may change or be removed in a future version of the
      # generator.
      #
      # @param method_name [Symbol] The name of the method being called, like `:create`.
      #
      # @param params [Object] The params the method was called with.
      #
      # @return [Object]
      private def before_send(method_name, params) = params # rubocop:disable Lint/UnusedMethodArgument
    end
  end
end
