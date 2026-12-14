# frozen_string_literal: true

module Turbopuffer
  module Models
    # Copies all documents from another namespace into this one. The destination
    # namespace must be empty. Either the name of a namespace in the same organization
    # and region, or a configuration object to copy from another organization or
    # region.
    module CopyFromNamespaceParams
      extend Turbopuffer::Internal::Type::Union

      # The namespace to copy documents from.
      variant String

      # Configuration for copying documents from another namespace.
      variant -> { Turbopuffer::CopyFromNamespaceParams::CopyFromNamespaceConfig }

      class CopyFromNamespaceConfig < Turbopuffer::Internal::Type::BaseModel
        # @!attribute source_namespace
        #   The namespace to copy documents from.
        #
        #   @return [String]
        required :source_namespace, String

        # @!attribute source_api_key
        #   (Optional) An API key for the organization containing the source namespace. Omit
        #   to copy from the same organization.
        #
        #   @return [String, nil]
        optional :source_api_key, String

        # @!attribute source_region
        #   (Optional) The region of the source namespace, e.g. `aws-us-east-1`. Omit to
        #   copy from the same region.
        #
        #   @return [String, nil]
        optional :source_region, String

        # @!method initialize(source_namespace:, source_api_key: nil, source_region: nil)
        #   Some parameter documentations has been truncated, see
        #   {Turbopuffer::Models::CopyFromNamespaceParams::CopyFromNamespaceConfig} for more
        #   details.
        #
        #   Configuration for copying documents from another namespace.
        #
        #   @param source_namespace [String] The namespace to copy documents from.
        #
        #   @param source_api_key [String] (Optional) An API key for the organization containing the source namespace. Omit
        #
        #   @param source_region [String] (Optional) The region of the source namespace, e.g. `aws-us-east-1`. Omit to cop
      end

      # @!method self.variants
      #   @return [Array(String, Turbopuffer::Models::CopyFromNamespaceParams::CopyFromNamespaceConfig)]
    end
  end
end
