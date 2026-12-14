# typed: strong

module Turbopuffer
  module Models
    # The response to a request to cancel a copy.
    module CopyFromNamespaceCancellation
      extend Turbopuffer::Internal::Type::Union

      Variants =
        T.type_alias do
          T.any(
            Turbopuffer::CopyFromNamespaceCancellation::Accepted,
            Turbopuffer::CopyFromNamespaceCancellation::Finished
          )
        end

      class Accepted < Turbopuffer::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Turbopuffer::CopyFromNamespaceCancellation::Accepted,
              Turbopuffer::Internal::AnyHash
            )
          end

        # The original copy token. Use it to poll for the final result.
        sig { returns(String) }
        attr_accessor :token

        # The cancellation request was accepted (HTTP 202).
        sig { params(token: String).returns(T.attached_class) }
        def self.new(
          # The original copy token. Use it to poll for the final result.
          token:
        )
        end

        sig { override.returns({ token: String }) }
        def to_hash
        end
      end

      class Finished < Turbopuffer::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Turbopuffer::CopyFromNamespaceCancellation::Finished,
              Turbopuffer::Internal::AnyHash
            )
          end

        # The cancellation request had no effect.
        sig { returns(Symbol) }
        attr_accessor :status

        # The copy had already finished (HTTP 200).
        sig { params(status: Symbol).returns(T.attached_class) }
        def self.new(
          # The cancellation request had no effect.
          status: :OK
        )
        end

        sig { override.returns({ status: Symbol }) }
        def to_hash
        end
      end

      sig do
        override.returns(
          T::Array[Turbopuffer::CopyFromNamespaceCancellation::Variants]
        )
      end
      def self.variants
      end
    end
  end
end
