# frozen_string_literal: true

module Turbopuffer
  module Models
    # The encoding to use for vectors in the response. Defaults to `float`.
    module VectorEncoding
      extend Turbopuffer::Internal::Type::Enum

      # Return vectors as arrays of numbers.
      FLOAT = :float

      # Return vectors as base64-encoded strings of the vector serialized as little-endian float32.
      BASE64 = :base64

      # @!method self.values
      #   @return [Array<Symbol>]
    end
  end
end
