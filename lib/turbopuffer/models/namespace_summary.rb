# frozen_string_literal: true

module Turbopuffer
  module Models
    # @see Turbopuffer::Resources::Client#namespaces
    class NamespaceSummary < Turbopuffer::Internal::Type::BaseModel
      # @!attribute id
      #   The name of the namespace.
      #
      #   @return [String]
      required :id, String

      # @!method initialize(id:)
      #   A summary of a namespace.
      #
      #   @param id [String] The name of the namespace.
    end
  end
end
