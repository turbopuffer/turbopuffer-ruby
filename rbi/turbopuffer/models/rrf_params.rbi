# typed: strong

module Turbopuffer
  module Models
    class RrfParams < Turbopuffer::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(Turbopuffer::RrfParams, Turbopuffer::Internal::AnyHash)
        end

      # Attributes to fuse rows by instead of document `id`. Every subquery must include
      # these attributes in `include_attributes`. Each subquery contributes at most once
      # per merge key, keeping the row with the highest single-subquery RRF
      # contribution. Rows with a `null` value for any `merge_by` attribute fall back to
      # merging by their own `id`.
      sig { returns(T.nilable(T::Array[String])) }
      attr_reader :merge_by

      sig { params(merge_by: T::Array[String]).void }
      attr_writer :merge_by

      # RRF rank constant (`k`). Must be greater than zero. Defaults to `60`.
      sig { returns(T.nilable(Integer)) }
      attr_reader :rank_constant

      sig { params(rank_constant: Integer).void }
      attr_writer :rank_constant

      # A positive weight for each subquery, in the same order as `queries`. The number
      # of weights must match the number of subqueries. When omitted, every subquery has
      # a weight of `1`.
      sig { returns(T.nilable(T::Array[Float])) }
      attr_reader :weights

      sig { params(weights: T::Array[Float]).void }
      attr_writer :weights

      # Configuration options for RRF.
      sig do
        params(
          merge_by: T::Array[String],
          rank_constant: Integer,
          weights: T::Array[Float]
        ).returns(T.attached_class)
      end
      def self.new(
        # Attributes to fuse rows by instead of document `id`. Every subquery must include
        # these attributes in `include_attributes`. Each subquery contributes at most once
        # per merge key, keeping the row with the highest single-subquery RRF
        # contribution. Rows with a `null` value for any `merge_by` attribute fall back to
        # merging by their own `id`.
        merge_by: nil,
        # RRF rank constant (`k`). Must be greater than zero. Defaults to `60`.
        rank_constant: nil,
        # A positive weight for each subquery, in the same order as `queries`. The number
        # of weights must match the number of subqueries. When omitted, every subquery has
        # a weight of `1`.
        weights: nil
      )
      end

      sig do
        override.returns(
          {
            merge_by: T::Array[String],
            rank_constant: Integer,
            weights: T::Array[Float]
          }
        )
      end
      def to_hash
      end
    end
  end
end
