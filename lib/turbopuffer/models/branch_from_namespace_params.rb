# frozen_string_literal: true

module Turbopuffer
  module Models
    # Creates an instant, copy-on-write clone of another namespace. The destination
    # namespace must be empty. After branching, writes to either namespace don't
    # affect the other.
    module BranchFromNamespaceParams
      extend Turbopuffer::Internal::Type::Union

      # The namespace to create an instant, copy-on-write clone of.
      variant String

      # Configuration for branching from another namespace.
      variant -> { Turbopuffer::BranchFromNamespaceParams::BranchFromNamespaceConfig }

      class BranchFromNamespaceConfig < Turbopuffer::Internal::Type::BaseModel
        # @!attribute source_namespace
        #   The namespace to create an instant, copy-on-write clone of.
        #
        #   @return [String]
        required :source_namespace, String

        # @!method initialize(source_namespace:)
        #   Configuration for branching from another namespace.
        #
        #   @param source_namespace [String] The namespace to create an instant, copy-on-write clone of.
      end

      # @!method self.variants
      #   @return [Array(String, Turbopuffer::Models::BranchFromNamespaceParams::BranchFromNamespaceConfig)]
    end
  end
end
