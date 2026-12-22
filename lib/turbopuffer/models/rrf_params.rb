# frozen_string_literal: true

module Turbopuffer
  module Models
    class RrfParams < Turbopuffer::Internal::Type::BaseModel
      # @!attribute dedupe_by
      #   Attributes to deduplicate and fuse rows by instead of document `id`. Every
      #   subquery must return these attributes (via `include_attributes` or
      #   `exclude_attributes`). Each subquery contributes at most once per key, keeping
      #   the row with the highest single-subquery RRF contribution (breaking ties by
      #   earlier subquery). Rows with a `null` value for any `dedupe_by` attribute fall
      #   back to deduplicating by their own `id`.
      #
      #   @return [Array<String>, nil]
      optional :dedupe_by, Turbopuffer::Internal::Type::ArrayOf[String]

      # @!attribute rank_constant
      #   RRF rank constant (`k`). Must be greater than zero. Defaults to `60`.
      #
      #   @return [Integer, nil]
      optional :rank_constant, Integer

      # @!attribute weights
      #   A positive weight for each subquery, in the same order as `queries`. The number
      #   of weights must match the number of subqueries. When omitted, every subquery has
      #   a weight of `1`.
      #
      #   @return [Array<Float>, nil]
      optional :weights, Turbopuffer::Internal::Type::ArrayOf[Float]

      # @!method initialize(dedupe_by: nil, rank_constant: nil, weights: nil)
      #   Some parameter documentations has been truncated, see
      #   {Turbopuffer::Models::RrfParams} for more details.
      #
      #   Configuration options for reciprocal rank fusion (RRF).
      #
      #   @param dedupe_by [Array<String>] Attributes to deduplicate and fuse rows by instead of document `id`. Every subqu
      #
      #   @param rank_constant [Integer] RRF rank constant (`k`). Must be greater than zero. Defaults to `60`.
      #
      #   @param weights [Array<Float>] A positive weight for each subquery, in the same order as `queries`. The number
    end
  end
end
