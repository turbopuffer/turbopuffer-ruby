# typed: strong

module Turbopuffer
  module Resources
    class Namespaces
      # Create an instant, copy-on-write clone of a namespace. See
      # https://turbopuffer.com/docs/branching.
      sig do
        params(
          source_namespace: String,
          namespace: String,
          request_options: Turbopuffer::RequestOptions::OrHash
        ).returns(Turbopuffer::Models::NamespaceBranchFromResponse)
      end
      def branch_from(
        # Body param: The namespace to create an instant, copy-on-write clone of.
        source_namespace:,
        # Path param: The name of the namespace.
        namespace: nil,
        request_options: {}
      )
      end

      # Request cancellation of an asynchronous copy. Only `copy_from_namespace`
      # supports cancellation currently. Requires write access to the destination
      # namespace. Poll with the same token to check the outcome. A cancelled copy has
      # `result.error.status_code` set to 410. The copy can still succeed if it finishes
      # before cancellation takes effect. Cancellation does not undo committed writes or
      # their charges.
      sig do
        params(
          token: String,
          namespace: String,
          request_options: Turbopuffer::RequestOptions::OrHash
        ).returns(Turbopuffer::OperationCancellation::Variants)
      end
      def cancel_copy_from(
        # The operation token obtained when starting the copy.
        token,
        # The name of the namespace.
        namespace: nil,
        request_options: {}
      )
      end

      # Request cancellation of an asynchronous operation. Requires write access to the
      # namespace. Currently, only `copy_from_namespace` supports cancellation. Other
      # operation types return HTTP 400. The operation can finish before cancellation
      # takes effect. Poll with the same token until `status` is `finished`. If the
      # operation was cancelled, `result.error.status_code` is 410. Cancellation does
      # not undo committed writes or their charges. See
      # https://turbopuffer.com/docs/api-overview#cancelling-an-operation.
      sig do
        params(
          token: String,
          namespace: String,
          request_options: Turbopuffer::RequestOptions::OrHash
        ).returns(Turbopuffer::OperationCancellation::Variants)
      end
      def cancel_operation(
        # The token identifying the operation to cancel.
        token,
        # The name of the namespace.
        namespace: nil,
        request_options: {}
      )
      end

      # Copy all documents from another namespace into this one. See
      # https://turbopuffer.com/docs/write#param-copy_from_namespace.
      sig do
        params(
          source_namespace: String,
          namespace: String,
          dest_encryption:
            T.any(
              Turbopuffer::Encryption::CustomerManaged::OrHash,
              Turbopuffer::Encryption::Default::OrHash
            ),
          source_api_key: String,
          source_region: String,
          request_options: Turbopuffer::RequestOptions::OrHash
        ).returns(Turbopuffer::Models::NamespaceCopyFromResponse)
      end
      def copy_from(
        # Body param: The namespace to copy documents from.
        source_namespace:,
        # Path param: The name of the namespace.
        namespace: nil,
        # Body param: (Optional) The encryption configuration for the destination
        # namespace.
        dest_encryption: nil,
        # Body param: (Optional) An API key for the organization containing the source
        # namespace. Omit to copy from the same organization.
        source_api_key: nil,
        # Body param: (Optional) The region of the source namespace, e.g. `aws-us-east-1`.
        # Omit to copy from the same region.
        source_region: nil,
        request_options: {}
      )
      end

      # Delete a namespace and all of its documents. This can't be undone. See
      # https://turbopuffer.com/docs/delete-namespace.
      sig do
        params(
          namespace: T.nilable(String),
          request_options: Turbopuffer::RequestOptions::OrHash
        ).returns(Turbopuffer::Models::NamespaceDeleteAllResponse)
      end
      def delete_all(
        # The name of the namespace.
        namespace: nil,
        request_options: {}
      )
      end

      # Explain a query plan.
      sig do
        params(
          namespace: String,
          aggregate_by: T::Hash[Symbol, T.anything],
          compute_attributes: T::Hash[Symbol, T.anything],
          consistency:
            T.any(
              Turbopuffer::NamespaceExplainQueryParams::Consistency::Strong::OrHash,
              Turbopuffer::NamespaceExplainQueryParams::Consistency::Eventual::OrHash
            ),
          distance_metric: Turbopuffer::DistanceMetric::OrSymbol,
          exclude_attributes: T::Array[String],
          filters: T.anything,
          group_by: T::Array[T.anything],
          include_attributes: Turbopuffer::IncludeAttributes::Variants,
          limit: T.any(Integer, Turbopuffer::Limit::OrHash),
          offset: Integer,
          rank_by: T.anything,
          top_k: Integer,
          vector_encoding: Turbopuffer::VectorEncoding::OrSymbol,
          request_options: Turbopuffer::RequestOptions::OrHash
        ).returns(Turbopuffer::Models::NamespaceExplainQueryResponse)
      end
      def explain_query(
        # Path param: The name of the namespace.
        namespace: nil,
        # Body param: Aggregations to compute over all documents in the namespace that
        # match the filters.
        aggregate_by: nil,
        # Body param: Computes additional values on documents returned by a query. Each
        # key is the name of the computed attribute; each value is an expression
        # describing how to compute it.
        compute_attributes: nil,
        # Body param: The consistency level for a query.
        consistency: nil,
        # Body param: A function used to calculate vector similarity.
        distance_metric: nil,
        # Body param: List of attribute names to exclude from the response. All other
        # attributes will be included in the response.
        exclude_attributes: nil,
        # Body param: Exact filters for attributes to refine search results for. Think of
        # it as a SQL WHERE clause.
        filters: nil,
        # Body param: Groups documents by the specified attributes (the "group key")
        # before computing aggregates. Aggregates are computed separately for each group.
        group_by: nil,
        # Body param: Whether to include attributes in the response.
        include_attributes: nil,
        # Body param: Limits the documents returned. Either a total, or an object that can
        # also limit how many documents share the same attribute values. With a model
        # `rerank_by`, sets how many candidates to retrieve before reranking.
        limit: nil,
        # Body param: Number of documents to skip before returning results. Supported only
        # in v2 queries with an explicit `rank_by` and `top_k` or `limit`.
        offset: nil,
        # Body param: How to rank the documents in the namespace.
        rank_by: nil,
        # Body param: Alias for `limit.total`. The number of results to return.
        top_k: nil,
        # Body param: The encoding to use for vectors in the response. Defaults to
        # `float`.
        vector_encoding: nil,
        request_options: {}
      )
      end

      # Signal turbopuffer to prepare for low-latency requests. See
      # https://turbopuffer.com/docs/warm-cache.
      sig do
        params(
          namespace: T.nilable(String),
          request_options: Turbopuffer::RequestOptions::OrHash
        ).returns(Turbopuffer::Models::NamespaceHintCacheWarmResponse)
      end
      def hint_cache_warm(
        # The name of the namespace.
        namespace: nil,
        request_options: {}
      )
      end

      # Get metadata about a namespace. See https://turbopuffer.com/docs/metadata.
      sig do
        params(
          namespace: String,
          request_options: Turbopuffer::RequestOptions::OrHash
        ).returns(Turbopuffer::NamespaceMetadata)
      end
      def metadata(
        # The name of the namespace.
        namespace: nil,
        request_options: {}
      )
      end

      # Run multiple queries against a namespace concurrently, such as for a hybrid
      # search. Returns each query's results separately, or a single combined list when
      # `rerank_by` is set. See https://turbopuffer.com/docs/query#multi-queries.
      sig do
        params(
          queries:
            T::Array[Turbopuffer::NamespaceMultiQueryParams::Query::OrHash],
          namespace: String,
          consistency:
            T.any(
              Turbopuffer::NamespaceMultiQueryParams::Consistency::Strong::OrHash,
              Turbopuffer::NamespaceMultiQueryParams::Consistency::Eventual::OrHash
            ),
          limit: T.any(Integer, Turbopuffer::RerankLimit::OrHash),
          offset: Integer,
          rerank_by: T.anything,
          vector_encoding: Turbopuffer::VectorEncoding::OrSymbol,
          request_options: Turbopuffer::RequestOptions::OrHash
        ).returns(Turbopuffer::Models::NamespaceMultiQueryResponse)
      end
      def multi_query(
        # Body param: The queries to run. Each query has the same parameters as a single
        # query.
        queries:,
        # Path param: The name of the namespace.
        namespace: nil,
        # Body param: The consistency level for a query.
        consistency: nil,
        # Body param: Limits the total number of reranked documents returned.
        limit: nil,
        # Body param: Number of reranked documents to skip before returning results.
        # Requires `rerank_by` and `limit`.
        offset: nil,
        # Body param: How to combine the rows returned by each sub-query into a single
        # ranked list.
        rerank_by: nil,
        # Body param: The encoding to use for vectors in the response. Defaults to
        # `float`.
        vector_encoding: nil,
        request_options: {}
      )
      end

      # Retrieve the current status of a copy operation. See
      # https://turbopuffer.com/docs/api-overview#asynchronous-requests.
      sig do
        params(
          token: String,
          namespace: String,
          request_options: Turbopuffer::RequestOptions::OrHash
        ).returns(Turbopuffer::CopyFromNamespaceOperation::Variants)
      end
      def poll_copy_from(
        # The operation token obtained when starting the copy.
        token,
        # The name of the namespace.
        namespace: nil,
        request_options: {}
      )
      end

      # Query, filter, full-text search and vector search documents. See
      # https://turbopuffer.com/docs/query.
      sig do
        params(
          namespace: T.nilable(String),
          aggregate_by: T::Hash[Symbol, T.anything],
          compute_attributes: T::Hash[Symbol, T.anything],
          consistency:
            T.any(
              Turbopuffer::NamespaceQueryParams::Consistency::Strong::OrHash,
              Turbopuffer::NamespaceQueryParams::Consistency::Eventual::OrHash
            ),
          distance_metric: Turbopuffer::DistanceMetric::OrSymbol,
          exclude_attributes: T::Array[String],
          filters: T.anything,
          group_by: T::Array[T.anything],
          include_attributes: Turbopuffer::IncludeAttributes::Variants,
          limit: T.any(Integer, Turbopuffer::Limit::OrHash),
          offset: Integer,
          rank_by: T.anything,
          rerank_by: Turbopuffer::RerankModelParams::OrHash,
          top_k: Integer,
          vector_encoding: Turbopuffer::VectorEncoding::OrSymbol,
          request_options: Turbopuffer::RequestOptions::OrHash
        ).returns(Turbopuffer::Models::NamespaceQueryResponse)
      end
      def query(
        # Path param: The name of the namespace.
        namespace: nil,
        # Body param: Aggregations to compute over all documents in the namespace that
        # match the filters.
        aggregate_by: nil,
        # Body param: Computes additional values on documents returned by a query. Each
        # key is the name of the computed attribute; each value is an expression
        # describing how to compute it.
        compute_attributes: nil,
        # Body param: The consistency level for a query.
        consistency: nil,
        # Body param: A function used to calculate vector similarity.
        distance_metric: nil,
        # Body param: List of attribute names to exclude from the response. All other
        # attributes will be included in the response.
        exclude_attributes: nil,
        # Body param: Exact filters for attributes to refine search results for. Think of
        # it as a SQL WHERE clause.
        filters: nil,
        # Body param: Groups documents by the specified attributes (the "group key")
        # before computing aggregates. Aggregates are computed separately for each group.
        group_by: nil,
        # Body param: Whether to include attributes in the response.
        include_attributes: nil,
        # Body param: Limits the documents returned. Either a total, or an object that can
        # also limit how many documents share the same attribute values. With a model
        # `rerank_by`, sets how many candidates to retrieve before reranking.
        limit: nil,
        # Body param: Number of documents to skip before returning results. Supported only
        # in v2 queries with an explicit `rank_by` and `top_k` or `limit`.
        offset: nil,
        # Body param: How to rank the documents in the namespace.
        rank_by: nil,
        # Body param: Rerank retrieved candidates with a model.
        rerank_by: nil,
        # Body param: Alias for `limit.total`. The number of results to return.
        top_k: nil,
        # Body param: The encoding to use for vectors in the response. Defaults to
        # `float`.
        vector_encoding: nil,
        request_options: {}
      )
      end

      # Evaluate recall. Runs a sample of approximate nearest neighbor (ANN) searches
      # alongside exhaustive searches for the same query vectors, and reports how many
      # of the true nearest neighbors the ANN searches found. See
      # https://turbopuffer.com/docs/recall.
      sig do
        params(
          namespace: T.nilable(String),
          filters: T.anything,
          include_ground_truth: T::Boolean,
          num: Integer,
          rank_by: T.anything,
          top_k: Integer,
          request_options: Turbopuffer::RequestOptions::OrHash
        ).returns(Turbopuffer::Models::NamespaceRecallResponse)
      end
      def recall(
        # Path param: The name of the namespace.
        namespace: nil,
        # Body param: Filter by attributes. Same syntax as the query endpoint.
        filters: nil,
        # Body param: Include ground truth data (query vectors and true nearest neighbors)
        # in the response.
        include_ground_truth: nil,
        # Body param: The number of searches to run. Defaults to 25 when `rank_by` is
        # omitted. When `rank_by` is set, omit `num` or set it to 1.
        num: nil,
        # Body param: The ranking function to evaluate recall for. If provided, `num` must
        # be either null or 1.
        rank_by: nil,
        # Body param: Search for `top_k` nearest neighbors.
        top_k: nil,
        request_options: {}
      )
      end

      # Get namespace schema. See https://turbopuffer.com/docs/schema.
      sig do
        params(
          namespace: T.nilable(String),
          request_options: Turbopuffer::RequestOptions::OrHash
        ).returns(T::Hash[Symbol, Turbopuffer::AttributeSchemaConfig])
      end
      def schema(
        # The name of the namespace.
        namespace: nil,
        request_options: {}
      )
      end

      # Start copying all documents from another namespace into this one. Returns an
      # operation token without waiting for the copy to finish. Use the token to poll
      # for progress and the result or to request cancellation. See
      # https://turbopuffer.com/docs/api-overview#asynchronous-requests.
      sig do
        params(
          source_namespace: String,
          namespace: String,
          dest_encryption:
            T.any(
              Turbopuffer::Encryption::CustomerManaged::OrHash,
              Turbopuffer::Encryption::Default::OrHash
            ),
          source_api_key: String,
          source_region: String,
          request_options: Turbopuffer::RequestOptions::OrHash
        ).returns(Turbopuffer::Models::NamespaceStartCopyFromResponse)
      end
      def start_copy_from(
        # Body param: The namespace to copy documents from.
        source_namespace:,
        # Path param: The name of the namespace.
        namespace: nil,
        # Body param: (Optional) The encryption configuration for the destination
        # namespace.
        dest_encryption: nil,
        # Body param: (Optional) An API key for the organization containing the source
        # namespace. Omit to copy from the same organization.
        source_api_key: nil,
        # Body param: (Optional) The region of the source namespace, e.g. `aws-us-east-1`.
        # Omit to copy from the same region.
        source_region: nil,
        request_options: {}
      )
      end

      # Update metadata configuration for a namespace. See
      # https://turbopuffer.com/docs/metadata#change-metadata.
      sig do
        params(
          namespace: String,
          pinning:
            T.nilable(T.any(T::Boolean, Turbopuffer::PinningConfig::OrHash)),
          read_only: T::Boolean,
          request_options: Turbopuffer::RequestOptions::OrHash
        ).returns(Turbopuffer::NamespaceMetadata)
      end
      def update_metadata(
        # Path param: The name of the namespace.
        namespace: nil,
        # Body param: Configuration for namespace pinning.
        #
        # - Missing field: no change to pinning configuration
        # - `null` or `false`: explicitly remove pinning
        # - `true`: enable pinning with default configuration
        # - Object: set pinning configuration
        pinning: nil,
        # Body param: Set to `true` to reject document and schema writes, or `false` to
        # allow them. Writes already in progress may still commit. Metadata updates remain
        # available.
        read_only: nil,
        request_options: {}
      )
      end

      # Update namespace schema. See
      # https://turbopuffer.com/docs/schema#change-the-schema.
      sig do
        params(
          namespace: T.nilable(String),
          schema:
            T::Hash[
              Symbol,
              T.any(
                String,
                Turbopuffer::AttributeSchemaConfig::OrHash,
                Turbopuffer::AttributeSchemaDrop::OrHash
              )
            ],
          request_options: Turbopuffer::RequestOptions::OrHash
        ).returns(T::Hash[Symbol, Turbopuffer::AttributeSchemaConfig])
      end
      def update_schema(
        # Path param: The name of the namespace.
        namespace: nil,
        # Body param: The desired schema for the namespace.
        schema: nil,
        request_options: {}
      )
      end

      # Create, update, or delete documents. See https://turbopuffer.com/docs/write.
      sig do
        params(
          namespace: String,
          branch_from_namespace:
            T.any(
              String,
              Turbopuffer::BranchFromNamespaceParams::BranchFromNamespaceConfig::OrHash
            ),
          copy_from_namespace:
            T.any(
              String,
              Turbopuffer::CopyFromNamespaceParams::CopyFromNamespaceConfig::OrHash
            ),
          create_namespace: T::Boolean,
          delete_by_filter: T.anything,
          delete_by_filter_allow_partial: T::Boolean,
          delete_condition: T.anything,
          deletes: T::Array[Turbopuffer::ID::Variants],
          disable_backpressure: T::Boolean,
          distance_metric: Turbopuffer::DistanceMetric::OrSymbol,
          encryption:
            T.any(
              Turbopuffer::Encryption::CustomerManaged::OrHash,
              Turbopuffer::Encryption::Default::OrHash
            ),
          patch_by_filter:
            Turbopuffer::NamespaceWriteParams::PatchByFilter::OrHash,
          patch_by_filter_allow_partial: T::Boolean,
          patch_columns: Turbopuffer::Columns::OrHash,
          patch_condition: T.anything,
          patch_rows: T::Array[Turbopuffer::Row::OrHash],
          return_affected_ids: T::Boolean,
          schema:
            T::Hash[
              Symbol,
              T.any(
                String,
                Turbopuffer::AttributeSchemaConfig::OrHash,
                Turbopuffer::AttributeSchemaDrop::OrHash
              )
            ],
          sharding: Turbopuffer::ShardingConfig::OrHash,
          upsert_columns: Turbopuffer::Columns::OrHash,
          upsert_condition: T.anything,
          upsert_rows: T::Array[Turbopuffer::Row::OrHash],
          request_options: Turbopuffer::RequestOptions::OrHash
        ).returns(Turbopuffer::Models::NamespaceWriteResponse)
      end
      def write(
        # Path param: The name of the namespace.
        namespace: nil,
        # Body param: Creates an instant, copy-on-write clone of another namespace. The
        # destination namespace must be empty. After branching, writes to either namespace
        # don't affect the other.
        branch_from_namespace: nil,
        # Body param: Copies all documents from another namespace into this one. The
        # destination namespace must be empty. Either the name of a namespace in the same
        # organization and region, or a configuration object to copy from another
        # organization or region.
        copy_from_namespace: nil,
        # Body param: If `true`, ensures the namespace is created, even if the request
        # writes no documents. Creating an empty namespace requires the `id` type to be
        # declared in `schema`. If `false`, a namespace is never created, and a 404 is
        # returned if it does not exist. If omitted, a namespace is created by the first
        # request that writes documents.
        create_namespace: nil,
        # Body param: Deletes every document that matches this filter. Uses the same
        # syntax as `filters` in a query. Applied before any other write operations in the
        # same request. `delete_condition` doesn't apply to it.
        delete_by_filter: nil,
        # Body param: If `true`, a `delete_by_filter` that matches more than the maximum
        # number of documents (see https://turbopuffer.com/docs/limits) deletes up to that
        # maximum, and sets `rows_remaining` in the response if more documents may match.
        # Repeat the request to delete the rest. If `false`, such a request fails and
        # deletes nothing.
        delete_by_filter_allow_partial: nil,
        # Body param: A condition evaluated against the current value of each document
        # targeted by a delete write. Only documents that pass the condition are deleted.
        delete_condition: nil,
        # Body param: The IDs of documents to delete.
        deletes: nil,
        # Body param: Disables write throttling (HTTP 429 responses) when a namespace's
        # unindexed data exceeds its limit, such as during initial data loading or bulk
        # updates. While over the limit, strongly consistent queries fail, so use eventual
        # consistency instead, which searches only part of the unindexed data.
        disable_backpressure: nil,
        # Body param: A function used to calculate vector similarity.
        distance_metric: nil,
        # Body param: The encryption configuration for a namespace.
        encryption: nil,
        # Body param: Sets the attributes in `patch` on every document that matches
        # `filters`. Applied after `delete_by_filter` but before any other write
        # operations in the same request.
        patch_by_filter: nil,
        # Body param: If `true`, a `patch_by_filter` that matches more than the maximum
        # number of documents (see https://turbopuffer.com/docs/limits) patches up to that
        # maximum, and sets `rows_remaining` in the response if more documents may match.
        # Repeat the request to patch the rest. If `false`, such a request fails and
        # patches nothing.
        patch_by_filter_allow_partial: nil,
        # Body param: Documents to patch, in a columnar format. Like `upsert_columns`, but
        # only the specified attributes are written. Patches to IDs that don't exist are
        # ignored. Vector attributes and embedding sources can't be patched.
        patch_columns: nil,
        # Body param: A condition evaluated against the current value of each document
        # targeted by a patch write. Only documents that pass the condition are patched.
        patch_condition: nil,
        # Body param: Documents to patch, in a row-based format. Like `upsert_rows`, but
        # only the specified attributes are written. Patches to IDs that don't exist are
        # ignored. Vector attributes and embedding sources can't be patched.
        patch_rows: nil,
        # Body param: If true, return the IDs of affected rows (deleted, patched,
        # upserted) in the response. For filtered and conditional writes, only IDs for
        # writes that succeeded will be included.
        return_affected_ids: nil,
        # Body param: The schema of the attributes attached to the documents.
        schema: nil,
        # Body param: Configuration for namespace sharding, which partitions a namespace's
        # documents across multiple internal shards to scale indexing and query throughput
        # beyond a single machine. Sharding can only be configured on a namespace's
        # inaugural write, and cannot be added to or changed on an existing namespace.
        sharding: nil,
        # Body param: Documents to upsert, in a columnar format. Existing documents with
        # matching IDs are overwritten entirely. Use `patch_columns` to update only
        # specific attributes.
        upsert_columns: nil,
        # Body param: A condition evaluated against the current value of each document
        # targeted by an upsert write. Only documents that pass the condition are
        # upserted.
        upsert_condition: nil,
        # Body param: Documents to upsert, in a row-based format. Each row has an `id` and
        # any number of other attributes. Existing documents with matching IDs are
        # overwritten entirely. Use `patch_rows` to update only specific attributes. If
        # the namespace has vector attributes, every document must include all of them.
        upsert_rows: nil,
        request_options: {}
      )
      end

      # @api private
      sig { params(client: Turbopuffer::Client).returns(T.attached_class) }
      def self.new(client:)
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
      sig do
        params(method_name: Symbol, params: T.anything).returns(T.anything)
      end
      private def before_send(
        # The name of the method being called, like `:create`.
        method_name,
        # The params the method was called with.
        params
      )
      end
    end
  end
end
