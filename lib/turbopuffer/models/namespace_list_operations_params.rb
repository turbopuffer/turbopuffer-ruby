# frozen_string_literal: true

module Turbopuffer
  module Models
    # @see Turbopuffer::Resources::Namespaces#list_operations
    class NamespaceListOperationsParams < Turbopuffer::Internal::Type::BaseModel
      extend Turbopuffer::Internal::Type::RequestParameters::Converter
      include Turbopuffer::Internal::Type::RequestParameters

      # @!attribute namespace
      #
      #   @return [String, nil]
      optional :namespace, String

      # @!attribute cursor
      #   Pass next_cursor from the previous response to retrieve the next page.
      #
      #   @return [String, nil]
      optional :cursor, String

      # @!attribute page_size
      #   The maximum number of operations to return per page.
      #
      #   @return [Integer, nil]
      optional :page_size, Integer

      # @!method initialize(namespace: nil, cursor: nil, page_size: nil, request_options: {})
      #   @param namespace [String]
      #
      #   @param cursor [String] Pass next_cursor from the previous response to retrieve the next page.
      #
      #   @param page_size [Integer] The maximum number of operations to return per page.
      #
      #   @param request_options [Turbopuffer::RequestOptions, Hash{Symbol=>Object}]
    end
  end
end
