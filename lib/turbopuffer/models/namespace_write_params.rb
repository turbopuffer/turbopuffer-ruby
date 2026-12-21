# frozen_string_literal: true

module Turbopuffer
  module Models
    # @see Turbopuffer::Resources::Namespaces#write
    class NamespaceWriteParams < Turbopuffer::Internal::Type::BaseModel
      extend Turbopuffer::Internal::Type::RequestParameters::Converter
      include Turbopuffer::Internal::Type::RequestParameters

      # @!attribute namespace
      #
      #   @return [String, nil]
      optional :namespace, String

      # @!attribute branch_from_namespace
      #   Creates an instant, copy-on-write clone of another namespace. The destination
      #   namespace must be empty. After branching, writes to either namespace don't
      #   affect the other.
      #
      #   @return [String, Turbopuffer::Models::BranchFromNamespaceParams::BranchFromNamespaceConfig, nil]
      optional :branch_from_namespace, union: -> { Turbopuffer::BranchFromNamespaceParams }

      # @!attribute copy_from_namespace
      #   Copies all documents from another namespace into this one. The destination
      #   namespace must be empty. Either the name of a namespace in the same organization
      #   and region, or a configuration object to copy from another organization or
      #   region.
      #
      #   @return [String, Turbopuffer::Models::CopyFromNamespaceParams::CopyFromNamespaceConfig, nil]
      optional :copy_from_namespace, union: -> { Turbopuffer::CopyFromNamespaceParams }

      # @!attribute create_namespace
      #   If `true`, ensures the namespace is created, even if the request writes no
      #   documents. Creating an empty namespace requires the `id` type to be declared in
      #   `schema`. If `false`, a namespace is never created, and a 404 is returned if it
      #   does not exist. If omitted, a namespace is created by the first request that
      #   writes documents.
      #
      #   @return [Boolean, nil]
      optional :create_namespace, Turbopuffer::Internal::Type::Boolean

      # @!attribute delete_by_filter
      #   Deletes every document that matches this filter. Uses the same syntax as
      #   `filters` in a query. Applied before any other write operations in the same
      #   request. `delete_condition` doesn't apply to it.
      #
      #   @return [Object, nil]
      optional :delete_by_filter, Turbopuffer::Internal::Type::Unknown

      # @!attribute delete_by_filter_allow_partial
      #   If `true`, a `delete_by_filter` that matches more than the maximum number of
      #   documents (see https://turbopuffer.com/docs/limits) deletes up to that maximum,
      #   and sets `rows_remaining` in the response if more documents may match. Repeat
      #   the request to delete the rest. If `false`, such a request fails and deletes
      #   nothing.
      #
      #   @return [Boolean, nil]
      optional :delete_by_filter_allow_partial, Turbopuffer::Internal::Type::Boolean

      # @!attribute delete_condition
      #   A condition evaluated against the current value of each document targeted by a
      #   delete write. Only documents that pass the condition are deleted.
      #
      #   @return [Object, nil]
      optional :delete_condition, Turbopuffer::Internal::Type::Unknown

      # @!attribute deletes
      #   The IDs of documents to delete.
      #
      #   @return [Array<String, Integer>, nil]
      optional :deletes, -> { Turbopuffer::Internal::Type::ArrayOf[union: Turbopuffer::ID] }

      # @!attribute disable_backpressure
      #   Disables write throttling (HTTP 429 responses) when a namespace's unindexed data
      #   exceeds its limit, such as during initial data loading or bulk updates. While
      #   over the limit, strongly consistent queries fail, so use eventual consistency
      #   instead, which searches only part of the unindexed data.
      #
      #   @return [Boolean, nil]
      optional :disable_backpressure, Turbopuffer::Internal::Type::Boolean

      # @!attribute distance_metric
      #   A function used to calculate vector similarity.
      #
      #   @return [Symbol, Turbopuffer::Models::DistanceMetric, nil]
      optional :distance_metric, enum: -> { Turbopuffer::DistanceMetric }

      # @!attribute encryption
      #   The encryption configuration for a namespace.
      #
      #   @return [Turbopuffer::Models::Encryption::CustomerManaged, Turbopuffer::Models::Encryption::Default, nil]
      optional :encryption, union: -> { Turbopuffer::Encryption }

      # @!attribute patch_by_filter
      #   Sets the attributes in `patch` on every document that matches `filters`. Applied
      #   after `delete_by_filter` but before any other write operations in the same
      #   request.
      #
      #   @return [Turbopuffer::Models::NamespaceWriteParams::PatchByFilter, nil]
      optional :patch_by_filter, -> { Turbopuffer::NamespaceWriteParams::PatchByFilter }

      # @!attribute patch_by_filter_allow_partial
      #   If `true`, a `patch_by_filter` that matches more than the maximum number of
      #   documents (see https://turbopuffer.com/docs/limits) patches up to that maximum,
      #   and sets `rows_remaining` in the response if more documents may match. Repeat
      #   the request to patch the rest. If `false`, such a request fails and patches
      #   nothing.
      #
      #   @return [Boolean, nil]
      optional :patch_by_filter_allow_partial, Turbopuffer::Internal::Type::Boolean

      # @!attribute patch_columns
      #   Documents to patch, in a columnar format. Like `upsert_columns`, but only the
      #   specified attributes are written. Patches to IDs that don't exist are ignored.
      #   Vector attributes and embedding sources can't be patched.
      #
      #   @return [Turbopuffer::Models::Columns, nil]
      optional :patch_columns, -> { Turbopuffer::Columns }

      # @!attribute patch_condition
      #   A condition evaluated against the current value of each document targeted by a
      #   patch write. Only documents that pass the condition are patched.
      #
      #   @return [Object, nil]
      optional :patch_condition, Turbopuffer::Internal::Type::Unknown

      # @!attribute patch_rows
      #   Documents to patch, in a row-based format. Like `upsert_rows`, but only the
      #   specified attributes are written. Patches to IDs that don't exist are ignored.
      #   Vector attributes and embedding sources can't be patched.
      #
      #   @return [Array<Turbopuffer::Models::Row>, nil]
      optional :patch_rows, -> { Turbopuffer::Internal::Type::ArrayOf[Turbopuffer::Row] }

      # @!attribute return_affected_ids
      #   If true, return the IDs of affected rows (deleted, patched, upserted) in the
      #   response. For filtered and conditional writes, only IDs for writes that
      #   succeeded will be included.
      #
      #   @return [Boolean, nil]
      optional :return_affected_ids, Turbopuffer::Internal::Type::Boolean

      # @!attribute schema
      #   The schema of the attributes attached to the documents.
      #
      #   @return [Hash{Symbol=>String, Turbopuffer::Models::AttributeSchemaConfig, Turbopuffer::Models::AttributeSchemaDrop}, nil]
      optional :schema, -> { Turbopuffer::Internal::Type::HashOf[union: Turbopuffer::AttributeSchema] }

      # @!attribute sharding
      #   Configuration for namespace sharding, which partitions a namespace's documents
      #   across multiple internal shards to scale indexing and query throughput beyond a
      #   single machine. Sharding can only be configured on a namespace's inaugural
      #   write, and cannot be added to or changed on an existing namespace.
      #
      #   @return [Turbopuffer::Models::ShardingConfig, nil]
      optional :sharding, -> { Turbopuffer::ShardingConfig }

      # @!attribute upsert_columns
      #   Documents to upsert, in a columnar format. Existing documents with matching IDs
      #   are overwritten entirely. Use `patch_columns` to update only specific
      #   attributes.
      #
      #   @return [Turbopuffer::Models::Columns, nil]
      optional :upsert_columns, -> { Turbopuffer::Columns }

      # @!attribute upsert_condition
      #   A condition evaluated against the current value of each document targeted by an
      #   upsert write. Only documents that pass the condition are upserted.
      #
      #   @return [Object, nil]
      optional :upsert_condition, Turbopuffer::Internal::Type::Unknown

      # @!attribute upsert_rows
      #   Documents to upsert, in a row-based format. Each row has an `id` and any number
      #   of other attributes. Existing documents with matching IDs are overwritten
      #   entirely. Use `patch_rows` to update only specific attributes. If the namespace
      #   has vector attributes, every document must include all of them.
      #
      #   @return [Array<Turbopuffer::Models::Row>, nil]
      optional :upsert_rows, -> { Turbopuffer::Internal::Type::ArrayOf[Turbopuffer::Row] }

      # @!method initialize(namespace: nil, branch_from_namespace: nil, copy_from_namespace: nil, create_namespace: nil, delete_by_filter: nil, delete_by_filter_allow_partial: nil, delete_condition: nil, deletes: nil, disable_backpressure: nil, distance_metric: nil, encryption: nil, patch_by_filter: nil, patch_by_filter_allow_partial: nil, patch_columns: nil, patch_condition: nil, patch_rows: nil, return_affected_ids: nil, schema: nil, sharding: nil, upsert_columns: nil, upsert_condition: nil, upsert_rows: nil, request_options: {})
      #   Some parameter documentations has been truncated, see
      #   {Turbopuffer::Models::NamespaceWriteParams} for more details.
      #
      #   @param namespace [String]
      #
      #   @param branch_from_namespace [String, Turbopuffer::Models::BranchFromNamespaceParams::BranchFromNamespaceConfig] Creates an instant, copy-on-write clone of another namespace. The destination na
      #
      #   @param copy_from_namespace [String, Turbopuffer::Models::CopyFromNamespaceParams::CopyFromNamespaceConfig] Copies all documents from another namespace into this one. The destination names
      #
      #   @param create_namespace [Boolean] If `true`, ensures the namespace is created, even if the request writes no docum
      #
      #   @param delete_by_filter [Object] Deletes every document that matches this filter. Uses the same syntax as `filter
      #
      #   @param delete_by_filter_allow_partial [Boolean] If `true`, a `delete_by_filter` that matches more than the maximum number of doc
      #
      #   @param delete_condition [Object] A condition evaluated against the current value of each document targeted by a d
      #
      #   @param deletes [Array<String, Integer>] The IDs of documents to delete.
      #
      #   @param disable_backpressure [Boolean] Disables write throttling (HTTP 429 responses) when a namespace's unindexed data
      #
      #   @param distance_metric [Symbol, Turbopuffer::Models::DistanceMetric] A function used to calculate vector similarity.
      #
      #   @param encryption [Turbopuffer::Models::Encryption::CustomerManaged, Turbopuffer::Models::Encryption::Default] The encryption configuration for a namespace.
      #
      #   @param patch_by_filter [Turbopuffer::Models::NamespaceWriteParams::PatchByFilter] Sets the attributes in `patch` on every document that matches `filters`. Applied
      #
      #   @param patch_by_filter_allow_partial [Boolean] If `true`, a `patch_by_filter` that matches more than the maximum number of docu
      #
      #   @param patch_columns [Turbopuffer::Models::Columns] Documents to patch, in a columnar format. Like `upsert_columns`, but only the sp
      #
      #   @param patch_condition [Object] A condition evaluated against the current value of each document targeted by a p
      #
      #   @param patch_rows [Array<Turbopuffer::Models::Row>] Documents to patch, in a row-based format. Like `upsert_rows`, but only the spec
      #
      #   @param return_affected_ids [Boolean] If true, return the IDs of affected rows (deleted, patched, upserted) in the res
      #
      #   @param schema [Hash{Symbol=>String, Turbopuffer::Models::AttributeSchemaConfig, Turbopuffer::Models::AttributeSchemaDrop}] The schema of the attributes attached to the documents.
      #
      #   @param sharding [Turbopuffer::Models::ShardingConfig] Configuration for namespace sharding, which partitions a namespace's documents a
      #
      #   @param upsert_columns [Turbopuffer::Models::Columns] Documents to upsert, in a columnar format. Existing documents with matching IDs
      #
      #   @param upsert_condition [Object] A condition evaluated against the current value of each document targeted by an
      #
      #   @param upsert_rows [Array<Turbopuffer::Models::Row>] Documents to upsert, in a row-based format. Each row has an `id` and any number
      #
      #   @param request_options [Turbopuffer::RequestOptions, Hash{Symbol=>Object}]

      class PatchByFilter < Turbopuffer::Internal::Type::BaseModel
        # @!attribute filters
        #   Filter by attributes. Same syntax as the query endpoint.
        #
        #   @return [Object]
        required :filters, Turbopuffer::Internal::Type::Unknown

        # @!attribute patch
        #   The attributes to set on each matching document, mapped to their new values.
        #   Vector attributes and embedding sources can't be patched.
        #
        #   @return [Hash{Symbol=>Object}]
        required :patch, Turbopuffer::Internal::Type::HashOf[Turbopuffer::Internal::Type::Unknown]

        # @!method initialize(filters:, patch:)
        #   Some parameter documentations has been truncated, see
        #   {Turbopuffer::Models::NamespaceWriteParams::PatchByFilter} for more details.
        #
        #   Sets the attributes in `patch` on every document that matches `filters`. Applied
        #   after `delete_by_filter` but before any other write operations in the same
        #   request.
        #
        #   @param filters [Object] Filter by attributes. Same syntax as the query endpoint.
        #
        #   @param patch [Hash{Symbol=>Object}] The attributes to set on each matching document, mapped to their new values. Vec
      end
    end
  end
end
