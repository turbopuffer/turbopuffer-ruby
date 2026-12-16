# typed: strong

module Turbopuffer
  # Encodes and decodes vectors as base64.
  module Vectors
    # The element types that {.decode} takes, and the number of bytes in each element.
    DTYPE_SIZES = T.let(T.unsafe(nil), T::Hash[Symbol, Integer])

    class << self
      # Encodes a vector as standard, padded base64 of its elements as little-endian
      # 32-bit floats, the encoding writes send.
      sig { params(floats: T::Array[Numeric]).returns(String) }
      def encode(floats)
      end

      # Decodes a vector from a query response: a base64 string of elements of type
      # `dtype` (`:f32`, `:f16`, or `:i8`), or an array of numbers, which is returned as
      # it is.
      sig do
        params(
          value: T.any(String, T::Array[Numeric]),
          dtype: T.any(Symbol, String)
        ).returns(T::Array[Numeric])
      end
      def decode(value, dtype: :f32)
      end

      # @api private
      sig { params(params: T.anything).returns(T.anything) }
      def encode_write_params(params)
      end
    end
  end
end
