# frozen_string_literal: true

module Turbopuffer
  module Models
    class Columns < Turbopuffer::Internal::Type::BaseModel
      # @!attribute id
      #   The IDs of the documents.
      #
      #   @return [Array<String, Integer>]
      required :id, -> { Turbopuffer::Internal::Type::ArrayOf[union: Turbopuffer::ID] }

      # @!attribute vector
      #   The vector embeddings of the documents, one per document.
      #
      #   @return [Array<Array<Float>, String>, Array<Float>, String, nil]
      optional :vector, union: -> { Turbopuffer::Columns::Vector }

      # @!method initialize(id:, vector: nil)
      #   A list of documents in columnar format. Each key is a column name, mapped to an
      #   array of values for that column.
      #
      #   @param id [Array<String, Integer>] The IDs of the documents.
      #
      #   @param vector [Array<Array<Float>, String>, Array<Float>, String] The vector embeddings of the documents, one per document.

      # The vector embeddings of the documents, one per document.
      #
      # @see Turbopuffer::Models::Columns#vector
      module Vector
        extend Turbopuffer::Internal::Type::Union

        # The vector embeddings of the documents.
        variant -> { Turbopuffer::Models::Columns::Vector::VectorArray }

        # A vector embedding associated with a document.
        variant union: -> { Turbopuffer::Vector }

        # @!method self.variants
        #   @return [Array(Array<Array<Float>, String>, Array<Float>, String)]

        # @type [Turbopuffer::Internal::Type::Converter]
        VectorArray = Turbopuffer::Internal::Type::ArrayOf[union: -> { Turbopuffer::Vector }]
      end
    end
  end
end
