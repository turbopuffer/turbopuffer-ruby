# typed: strong

module Turbopuffer
  module Models
    class NamespaceWriteParams < Turbopuffer::Internal::Type::BaseModel
      extend Turbopuffer::Internal::Type::RequestParameters::Converter
      include Turbopuffer::Internal::Type::RequestParameters

      OrHash =
        T.type_alias do
          T.any(
            Turbopuffer::NamespaceWriteParams,
            Turbopuffer::Internal::AnyHash
          )
        end

      sig { returns(T.nilable(String)) }
      attr_reader :namespace

      sig { params(namespace: String).void }
      attr_writer :namespace

      # Creates an instant, copy-on-write clone of another namespace. The destination
      # namespace must be empty. After branching, writes to either namespace don't
      # affect the other.
      sig do
        returns(
          T.nilable(
            T.any(
              String,
              Turbopuffer::BranchFromNamespaceParams::BranchFromNamespaceConfig
            )
          )
        )
      end
      attr_reader :branch_from_namespace

      sig do
        params(
          branch_from_namespace:
            T.any(
              String,
              Turbopuffer::BranchFromNamespaceParams::BranchFromNamespaceConfig::OrHash
            )
        ).void
      end
      attr_writer :branch_from_namespace

      # Copies all documents from another namespace into this one. The destination
      # namespace must be empty. Either the name of a namespace in the same organization
      # and region, or a configuration object to copy from another organization or
      # region.
      sig do
        returns(
          T.nilable(
            T.any(
              String,
              Turbopuffer::CopyFromNamespaceParams::CopyFromNamespaceConfig
            )
          )
        )
      end
      attr_reader :copy_from_namespace

      sig do
        params(
          copy_from_namespace:
            T.any(
              String,
              Turbopuffer::CopyFromNamespaceParams::CopyFromNamespaceConfig::OrHash
            )
        ).void
      end
      attr_writer :copy_from_namespace

      # If `true`, ensures the namespace is created, even if the request writes no
      # documents. Creating an empty namespace requires the `id` type to be declared in
      # `schema`. If `false`, a namespace is never created, and a 404 is returned if it
      # does not exist. If omitted, a namespace is created by the first request that
      # writes documents.
      sig { returns(T.nilable(T::Boolean)) }
      attr_reader :create_namespace

      sig { params(create_namespace: T::Boolean).void }
      attr_writer :create_namespace

      # Deletes every document that matches this filter. Uses the same syntax as
      # `filters` in a query. Applied before any other write operations in the same
      # request. `delete_condition` doesn't apply to it.
      sig { returns(T.nilable(T.anything)) }
      attr_reader :delete_by_filter

      sig { params(delete_by_filter: T.anything).void }
      attr_writer :delete_by_filter

      # If `true`, a `delete_by_filter` that matches more than the maximum number of
      # documents (see https://turbopuffer.com/docs/limits) deletes up to that maximum,
      # and sets `rows_remaining` in the response if more documents may match. Repeat
      # the request to delete the rest. If `false`, such a request fails and deletes
      # nothing.
      sig { returns(T.nilable(T::Boolean)) }
      attr_reader :delete_by_filter_allow_partial

      sig { params(delete_by_filter_allow_partial: T::Boolean).void }
      attr_writer :delete_by_filter_allow_partial

      # A condition evaluated against the current value of each document targeted by a
      # delete write. Only documents that pass the condition are deleted.
      sig { returns(T.nilable(T.anything)) }
      attr_reader :delete_condition

      sig { params(delete_condition: T.anything).void }
      attr_writer :delete_condition

      # The IDs of documents to delete.
      sig { returns(T.nilable(T::Array[Turbopuffer::ID::Variants])) }
      attr_reader :deletes

      sig { params(deletes: T::Array[Turbopuffer::ID::Variants]).void }
      attr_writer :deletes

      # Disables write throttling (HTTP 429 responses) when a namespace's unindexed data
      # exceeds its limit, such as during initial data loading or bulk updates. While
      # over the limit, strongly consistent queries fail, so use eventual consistency
      # instead, which searches only part of the unindexed data.
      sig { returns(T.nilable(T::Boolean)) }
      attr_reader :disable_backpressure

      sig { params(disable_backpressure: T::Boolean).void }
      attr_writer :disable_backpressure

      # A function used to calculate vector similarity.
      sig { returns(T.nilable(Turbopuffer::DistanceMetric::OrSymbol)) }
      attr_reader :distance_metric

      sig do
        params(distance_metric: Turbopuffer::DistanceMetric::OrSymbol).void
      end
      attr_writer :distance_metric

      # The encryption configuration for a namespace.
      sig do
        returns(
          T.nilable(
            T.any(
              Turbopuffer::Encryption::CustomerManaged,
              Turbopuffer::Encryption::Default
            )
          )
        )
      end
      attr_reader :encryption

      sig do
        params(
          encryption:
            T.any(
              Turbopuffer::Encryption::CustomerManaged::OrHash,
              Turbopuffer::Encryption::Default::OrHash
            )
        ).void
      end
      attr_writer :encryption

      # Sets the attributes in `patch` on every document that matches `filters`. Applied
      # after `delete_by_filter` but before any other write operations in the same
      # request.
      sig do
        returns(T.nilable(Turbopuffer::NamespaceWriteParams::PatchByFilter))
      end
      attr_reader :patch_by_filter

      sig do
        params(
          patch_by_filter:
            Turbopuffer::NamespaceWriteParams::PatchByFilter::OrHash
        ).void
      end
      attr_writer :patch_by_filter

      # If `true`, a `patch_by_filter` that matches more than the maximum number of
      # documents (see https://turbopuffer.com/docs/limits) patches up to that maximum,
      # and sets `rows_remaining` in the response if more documents may match. Repeat
      # the request to patch the rest. If `false`, such a request fails and patches
      # nothing.
      sig { returns(T.nilable(T::Boolean)) }
      attr_reader :patch_by_filter_allow_partial

      sig { params(patch_by_filter_allow_partial: T::Boolean).void }
      attr_writer :patch_by_filter_allow_partial

      # Documents to patch, in a columnar format. Like `upsert_columns`, but only the
      # specified attributes are written. Patches to IDs that don't exist are ignored.
      # Vector attributes and embedding sources can't be patched.
      sig { returns(T.nilable(Turbopuffer::Columns)) }
      attr_reader :patch_columns

      sig { params(patch_columns: Turbopuffer::Columns::OrHash).void }
      attr_writer :patch_columns

      # A condition evaluated against the current value of each document targeted by a
      # patch write. Only documents that pass the condition are patched.
      sig { returns(T.nilable(T.anything)) }
      attr_reader :patch_condition

      sig { params(patch_condition: T.anything).void }
      attr_writer :patch_condition

      # Documents to patch, in a row-based format. Like `upsert_rows`, but only the
      # specified attributes are written. Patches to IDs that don't exist are ignored.
      # Vector attributes and embedding sources can't be patched.
      sig { returns(T.nilable(T::Array[Turbopuffer::Row])) }
      attr_reader :patch_rows

      sig { params(patch_rows: T::Array[Turbopuffer::Row::OrHash]).void }
      attr_writer :patch_rows

      # If true, return the IDs of affected rows (deleted, patched, upserted) in the
      # response. For filtered and conditional writes, only IDs for writes that
      # succeeded will be included.
      sig { returns(T.nilable(T::Boolean)) }
      attr_reader :return_affected_ids

      sig { params(return_affected_ids: T::Boolean).void }
      attr_writer :return_affected_ids

      # The schema of the attributes attached to the documents.
      sig do
        returns(
          T.nilable(
            T::Hash[
              Symbol,
              T.any(
                String,
                Turbopuffer::AttributeSchemaConfig,
                Turbopuffer::AttributeSchemaDrop
              )
            ]
          )
        )
      end
      attr_reader :schema

      sig do
        params(
          schema:
            T::Hash[
              Symbol,
              T.any(
                String,
                Turbopuffer::AttributeSchemaConfig::OrHash,
                Turbopuffer::AttributeSchemaDrop::OrHash
              )
            ]
        ).void
      end
      attr_writer :schema

      # Configuration for namespace sharding, which partitions a namespace's documents
      # across multiple internal shards to scale indexing and query throughput beyond a
      # single machine. Sharding can only be configured on a namespace's inaugural
      # write, and cannot be added to or changed on an existing namespace.
      sig { returns(T.nilable(Turbopuffer::ShardingConfig)) }
      attr_reader :sharding

      sig { params(sharding: Turbopuffer::ShardingConfig::OrHash).void }
      attr_writer :sharding

      # Documents to upsert, in a columnar format. Existing documents with matching IDs
      # are overwritten entirely. Use `patch_columns` to update only specific
      # attributes.
      sig { returns(T.nilable(Turbopuffer::Columns)) }
      attr_reader :upsert_columns

      sig { params(upsert_columns: Turbopuffer::Columns::OrHash).void }
      attr_writer :upsert_columns

      # A condition evaluated against the current value of each document targeted by an
      # upsert write. Only documents that pass the condition are upserted.
      sig { returns(T.nilable(T.anything)) }
      attr_reader :upsert_condition

      sig { params(upsert_condition: T.anything).void }
      attr_writer :upsert_condition

      # Documents to upsert, in a row-based format. Each row has an `id` and any number
      # of other attributes. Existing documents with matching IDs are overwritten
      # entirely. Use `patch_rows` to update only specific attributes. If the namespace
      # has vector attributes, every document must include all of them.
      sig { returns(T.nilable(T::Array[Turbopuffer::Row])) }
      attr_reader :upsert_rows

      sig { params(upsert_rows: T::Array[Turbopuffer::Row::OrHash]).void }
      attr_writer :upsert_rows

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
        ).returns(T.attached_class)
      end
      def self.new(
        namespace: nil,
        # Creates an instant, copy-on-write clone of another namespace. The destination
        # namespace must be empty. After branching, writes to either namespace don't
        # affect the other.
        branch_from_namespace: nil,
        # Copies all documents from another namespace into this one. The destination
        # namespace must be empty. Either the name of a namespace in the same organization
        # and region, or a configuration object to copy from another organization or
        # region.
        copy_from_namespace: nil,
        # If `true`, ensures the namespace is created, even if the request writes no
        # documents. Creating an empty namespace requires the `id` type to be declared in
        # `schema`. If `false`, a namespace is never created, and a 404 is returned if it
        # does not exist. If omitted, a namespace is created by the first request that
        # writes documents.
        create_namespace: nil,
        # Deletes every document that matches this filter. Uses the same syntax as
        # `filters` in a query. Applied before any other write operations in the same
        # request. `delete_condition` doesn't apply to it.
        delete_by_filter: nil,
        # If `true`, a `delete_by_filter` that matches more than the maximum number of
        # documents (see https://turbopuffer.com/docs/limits) deletes up to that maximum,
        # and sets `rows_remaining` in the response if more documents may match. Repeat
        # the request to delete the rest. If `false`, such a request fails and deletes
        # nothing.
        delete_by_filter_allow_partial: nil,
        # A condition evaluated against the current value of each document targeted by a
        # delete write. Only documents that pass the condition are deleted.
        delete_condition: nil,
        # The IDs of documents to delete.
        deletes: nil,
        # Disables write throttling (HTTP 429 responses) when a namespace's unindexed data
        # exceeds its limit, such as during initial data loading or bulk updates. While
        # over the limit, strongly consistent queries fail, so use eventual consistency
        # instead, which searches only part of the unindexed data.
        disable_backpressure: nil,
        # A function used to calculate vector similarity.
        distance_metric: nil,
        # The encryption configuration for a namespace.
        encryption: nil,
        # Sets the attributes in `patch` on every document that matches `filters`. Applied
        # after `delete_by_filter` but before any other write operations in the same
        # request.
        patch_by_filter: nil,
        # If `true`, a `patch_by_filter` that matches more than the maximum number of
        # documents (see https://turbopuffer.com/docs/limits) patches up to that maximum,
        # and sets `rows_remaining` in the response if more documents may match. Repeat
        # the request to patch the rest. If `false`, such a request fails and patches
        # nothing.
        patch_by_filter_allow_partial: nil,
        # Documents to patch, in a columnar format. Like `upsert_columns`, but only the
        # specified attributes are written. Patches to IDs that don't exist are ignored.
        # Vector attributes and embedding sources can't be patched.
        patch_columns: nil,
        # A condition evaluated against the current value of each document targeted by a
        # patch write. Only documents that pass the condition are patched.
        patch_condition: nil,
        # Documents to patch, in a row-based format. Like `upsert_rows`, but only the
        # specified attributes are written. Patches to IDs that don't exist are ignored.
        # Vector attributes and embedding sources can't be patched.
        patch_rows: nil,
        # If true, return the IDs of affected rows (deleted, patched, upserted) in the
        # response. For filtered and conditional writes, only IDs for writes that
        # succeeded will be included.
        return_affected_ids: nil,
        # The schema of the attributes attached to the documents.
        schema: nil,
        # Configuration for namespace sharding, which partitions a namespace's documents
        # across multiple internal shards to scale indexing and query throughput beyond a
        # single machine. Sharding can only be configured on a namespace's inaugural
        # write, and cannot be added to or changed on an existing namespace.
        sharding: nil,
        # Documents to upsert, in a columnar format. Existing documents with matching IDs
        # are overwritten entirely. Use `patch_columns` to update only specific
        # attributes.
        upsert_columns: nil,
        # A condition evaluated against the current value of each document targeted by an
        # upsert write. Only documents that pass the condition are upserted.
        upsert_condition: nil,
        # Documents to upsert, in a row-based format. Each row has an `id` and any number
        # of other attributes. Existing documents with matching IDs are overwritten
        # entirely. Use `patch_rows` to update only specific attributes. If the namespace
        # has vector attributes, every document must include all of them.
        upsert_rows: nil,
        request_options: {}
      )
      end

      sig do
        override.returns(
          {
            namespace: String,
            branch_from_namespace:
              T.any(
                String,
                Turbopuffer::BranchFromNamespaceParams::BranchFromNamespaceConfig
              ),
            copy_from_namespace:
              T.any(
                String,
                Turbopuffer::CopyFromNamespaceParams::CopyFromNamespaceConfig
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
                Turbopuffer::Encryption::CustomerManaged,
                Turbopuffer::Encryption::Default
              ),
            patch_by_filter: Turbopuffer::NamespaceWriteParams::PatchByFilter,
            patch_by_filter_allow_partial: T::Boolean,
            patch_columns: Turbopuffer::Columns,
            patch_condition: T.anything,
            patch_rows: T::Array[Turbopuffer::Row],
            return_affected_ids: T::Boolean,
            schema:
              T::Hash[
                Symbol,
                T.any(
                  String,
                  Turbopuffer::AttributeSchemaConfig,
                  Turbopuffer::AttributeSchemaDrop
                )
              ],
            sharding: Turbopuffer::ShardingConfig,
            upsert_columns: Turbopuffer::Columns,
            upsert_condition: T.anything,
            upsert_rows: T::Array[Turbopuffer::Row],
            request_options: Turbopuffer::RequestOptions
          }
        )
      end
      def to_hash
      end

      class PatchByFilter < Turbopuffer::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Turbopuffer::NamespaceWriteParams::PatchByFilter,
              Turbopuffer::Internal::AnyHash
            )
          end

        # Filter by attributes. Same syntax as the query endpoint.
        sig { returns(T.anything) }
        attr_accessor :filters

        # The attributes to set on each matching document, mapped to their new values.
        # Vector attributes and embedding sources can't be patched.
        sig { returns(T::Hash[Symbol, T.anything]) }
        attr_accessor :patch

        # Sets the attributes in `patch` on every document that matches `filters`. Applied
        # after `delete_by_filter` but before any other write operations in the same
        # request.
        sig do
          params(
            filters: T.anything,
            patch: T::Hash[Symbol, T.anything]
          ).returns(T.attached_class)
        end
        def self.new(
          # Filter by attributes. Same syntax as the query endpoint.
          filters:,
          # The attributes to set on each matching document, mapped to their new values.
          # Vector attributes and embedding sources can't be patched.
          patch:
        )
        end

        sig do
          override.returns(
            { filters: T.anything, patch: T::Hash[Symbol, T.anything] }
          )
        end
        def to_hash
        end
      end
    end
  end
end
