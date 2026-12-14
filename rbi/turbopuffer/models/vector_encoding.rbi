# typed: strong

module Turbopuffer
  module Models
    # The encoding to use for vectors in the response. Defaults to `float`.
    module VectorEncoding
      extend Turbopuffer::Internal::Type::Enum

      TaggedSymbol = T.type_alias { T.all(Symbol, Turbopuffer::VectorEncoding) }
      OrSymbol = T.type_alias { T.any(Symbol, String) }

      # Return vectors as arrays of numbers.
      FLOAT = T.let(:float, Turbopuffer::VectorEncoding::TaggedSymbol)

      # Return vectors as base64-encoded strings of the vector serialized as little-endian float32.
      BASE64 = T.let(:base64, Turbopuffer::VectorEncoding::TaggedSymbol)

      sig do
        override.returns(T::Array[Turbopuffer::VectorEncoding::TaggedSymbol])
      end
      def self.values
      end
    end
  end
end
