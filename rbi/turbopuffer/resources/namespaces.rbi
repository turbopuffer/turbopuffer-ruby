# typed: strong

module Turbopuffer
  module Resources
    class Namespaces
      # Creates an instant, copy-on-write clone of a namespace.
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

      # Copy all documents from another namespace into this one.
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
        # namespace
        source_api_key: nil,
        # Body param: (Optional) The region of the source namespace.
        source_region: nil,
        request_options: {}
      )
      end

      # Delete namespace.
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
        # Body param: Limits the documents returned by a query.
        limit: nil,
        # Body param: Number of documents to skip before returning results. Supported only
        # in v2 queries with an explicit `rank_by` and `top_k` or `limit`.
        offset: nil,
        # Body param: How to rank the documents in the namespace.
        rank_by: nil,
        # Body param: The number of results to return.
        top_k: nil,
        # Body param: The encoding to use for vectors in the response.
        vector_encoding: nil,
        request_options: {}
      )
      end

      # Signal turbopuffer to prepare for low-latency requests.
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

      # List running and recently finished asynchronous operations in a namespace,
      # oldest start time first. Requires an API key with admin permissions. Poll an
      # individual operation by token for progress and results.
      sig do
        params(
          namespace: String,
          cursor: String,
          page_size: Integer,
          request_options: Turbopuffer::RequestOptions::OrHash
        ).returns(
          Turbopuffer::Internal::OperationPage[Turbopuffer::OperationSummary]
        )
      end
      def list_operations(
        # Path param: The name of the namespace.
        namespace: nil,
        # Query param: Pass next_cursor from the previous response to retrieve the next
        # page.
        cursor: nil,
        # Query param: The maximum number of operations to return per page.
        page_size: nil,
        request_options: {}
      )
      end

      # Get metadata about a namespace.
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

      # Issue multiple concurrent queries filter or search documents.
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
        # Body param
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
        # Body param: The encoding to use for vectors in the response.
        vector_encoding: nil,
        request_options: {}
      )
      end

      # Retrieve the current status of a copy operation.
      sig do
        params(
          token: String,
          namespace: String,
          request_options: Turbopuffer::RequestOptions::OrHash
        ).returns(Turbopuffer::CopyFromNamespaceOperation::Variants)
      end
      def poll_copy_from(
        # The operation token returned when starting the copy or listing operations.
        token,
        # The name of the namespace.
        namespace: nil,
        request_options: {}
      )
      end

      # Query, filter, full-text search and vector search documents.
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
        # Body param: Limits the documents returned by a query.
        limit: nil,
        # Body param: Number of documents to skip before returning results. Supported only
        # in v2 queries with an explicit `rank_by` and `top_k` or `limit`.
        offset: nil,
        # Body param: How to rank the documents in the namespace.
        rank_by: nil,
        # Body param: Rerank retrieved candidates with a model.
        rerank_by: nil,
        # Body param: The number of results to return.
        top_k: nil,
        # Body param: The encoding to use for vectors in the response.
        vector_encoding: nil,
        request_options: {}
      )
      end

      # Evaluate recall.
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
        # Body param: The number of searches to run.
        num: nil,
        # Body param: The ranking function to evaluate recall for. If provided, `num` must
        # be either null or 1.
        rank_by: nil,
        # Body param: Search for `top_k` nearest neighbors.
        top_k: nil,
        request_options: {}
      )
      end

      # Get namespace schema.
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
      # for progress and the result.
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
        # namespace
        source_api_key: nil,
        # Body param: (Optional) The region of the source namespace.
        source_region: nil,
        request_options: {}
      )
      end

      # Update metadata configuration for a namespace.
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

      # Update namespace schema.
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

      # Create, update, or delete documents.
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
        # Body param: The namespace to create an instant, copy-on-write clone of.
        branch_from_namespace: nil,
        # Body param: The namespace to copy documents from.
        copy_from_namespace: nil,
        # Body param: If `true`, ensures the namespace is created, even if the request
        # writes no documents. Creating an empty namespace requires the `id` type to be
        # declared in `schema`. If `false`, a namespace is never created, and a 404 is
        # returned if it does not exist. If omitted, a namespace is created by the first
        # request that writes documents.
        create_namespace: nil,
        # Body param: The filter specifying which documents to delete.
        delete_by_filter: nil,
        # Body param: Allow partial completion when filter matches too many documents.
        delete_by_filter_allow_partial: nil,
        # Body param: A condition evaluated against the current value of each document
        # targeted by a delete write. Only documents that pass the condition are deleted.
        delete_condition: nil,
        # Body param
        deletes: nil,
        # Body param: Disables write throttling (HTTP 429 responses) during high-volume
        # ingestion.
        disable_backpressure: nil,
        # Body param: A function used to calculate vector similarity.
        distance_metric: nil,
        # Body param: The encryption configuration for a namespace.
        encryption: nil,
        # Body param: Sets the attributes in `patch` on every document that matches
        # `filters`.
        patch_by_filter: nil,
        # Body param: Allow partial completion when filter matches too many documents.
        patch_by_filter_allow_partial: nil,
        # Body param: A list of documents in columnar format. Each key is a column name,
        # mapped to an array of values for that column.
        patch_columns: nil,
        # Body param: A condition evaluated against the current value of each document
        # targeted by a patch write. Only documents that pass the condition are patched.
        patch_condition: nil,
        # Body param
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
        # Body param: A list of documents in columnar format. Each key is a column name,
        # mapped to an array of values for that column.
        upsert_columns: nil,
        # Body param: A condition evaluated against the current value of each document
        # targeted by an upsert write. Only documents that pass the condition are
        # upserted.
        upsert_condition: nil,
        # Body param
        upsert_rows: nil,
        request_options: {}
      )
      end

      # @api private
      sig { params(client: Turbopuffer::Client).returns(T.attached_class) }
      def self.new(client:)
      end
    end
  end
end
