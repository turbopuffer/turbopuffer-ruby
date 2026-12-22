# typed: strong

module Turbopuffer
  module Models
    class RrfParams < Turbopuffer::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(Turbopuffer::RrfParams, Turbopuffer::Internal::AnyHash)
        end

      # Attributes to deduplicate and fuse rows by instead of document `id`. Every
      # subquery must return these attributes (via `include_attributes` or
      # `exclude_attributes`). Each subquery contributes at most once per key, keeping
      # the row with the highest single-subquery RRF contribution (breaking ties by
      # earlier subquery). Rows with a `null` value for any `dedupe_by` attribute fall
      # back to deduplicating by their own `id`.
      sig { returns(T.nilable(T::Array[String])) }
      attr_reader :dedupe_by

      sig { params(dedupe_by: T::Array[String]).void }
      attr_writer :dedupe_by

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

      # Configuration options for reciprocal rank fusion (RRF).
      sig do
        params(
          dedupe_by: T::Array[String],
          rank_constant: Integer,
          weights: T::Array[Float]
        ).returns(T.attached_class)
      end
      def self.new(
        # Attributes to deduplicate and fuse rows by instead of document `id`. Every
        # subquery must return these attributes (via `include_attributes` or
        # `exclude_attributes`). Each subquery contributes at most once per key, keeping
        # the row with the highest single-subquery RRF contribution (breaking ties by
        # earlier subquery). Rows with a `null` value for any `dedupe_by` attribute fall
        # back to deduplicating by their own `id`.
        dedupe_by: nil,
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
            dedupe_by: T::Array[String],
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
