# frozen_string_literal: true

module Turbopuffer
  module Models
    # @see Turbopuffer::Resources::Namespaces#start_copy_from
    class NamespaceStartCopyFromParams < Turbopuffer::Internal::Type::BaseModel
      extend Turbopuffer::Internal::Type::RequestParameters::Converter
      include Turbopuffer::Internal::Type::RequestParameters

      # @!attribute namespace
      #
      #   @return [String, nil]
      optional :namespace, String

      # @!attribute source_namespace
      #   The namespace to copy documents from.
      #
      #   @return [String]
      required :source_namespace, String

      # @!attribute dest_encryption
      #   (Optional) The encryption configuration for the destination namespace.
      #
      #   @return [Turbopuffer::Models::Encryption::CustomerManaged, Turbopuffer::Models::Encryption::Default, nil]
      optional :dest_encryption, union: -> { Turbopuffer::Encryption }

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

      # @!method initialize(source_namespace:, namespace: nil, dest_encryption: nil, source_api_key: nil, source_region: nil, request_options: {})
      #   Some parameter documentations has been truncated, see
      #   {Turbopuffer::Models::NamespaceStartCopyFromParams} for more details.
      #
      #   @param source_namespace [String] The namespace to copy documents from.
      #
      #   @param namespace [String]
      #
      #   @param dest_encryption [Turbopuffer::Models::Encryption::CustomerManaged, Turbopuffer::Models::Encryption::Default] (Optional) The encryption configuration for the destination namespace.
      #
      #   @param source_api_key [String] (Optional) An API key for the organization containing the source namespace. Omit
      #
      #   @param source_region [String] (Optional) The region of the source namespace, e.g. `aws-us-east-1`. Omit to cop
      #
      #   @param request_options [Turbopuffer::RequestOptions, Hash{Symbol=>Object}]
    end
  end
end
