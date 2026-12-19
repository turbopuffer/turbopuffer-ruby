# typed: strong

module Turbopuffer
  module Models
    # The response to a request to cancel an asynchronous operation.
    module OperationCancellation
      extend Turbopuffer::Internal::Type::Union

      Variants =
        T.type_alias do
          T.any(
            Turbopuffer::OperationCancellation::Accepted,
            Turbopuffer::OperationCancellation::Finished
          )
        end

      class Accepted < Turbopuffer::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Turbopuffer::OperationCancellation::Accepted,
              Turbopuffer::Internal::AnyHash
            )
          end

        # The original operation token. Use it to poll for the final result.
        sig { returns(String) }
        attr_accessor :token

        # The cancellation request was accepted (HTTP 202).
        sig { params(token: String).returns(T.attached_class) }
        def self.new(
          # The original operation token. Use it to poll for the final result.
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
              Turbopuffer::OperationCancellation::Finished,
              Turbopuffer::Internal::AnyHash
            )
          end

        # The operation may have succeeded, failed, or been cancelled.
        sig { returns(Symbol) }
        attr_accessor :status

        # The operation has already finished (HTTP 200).
        sig { params(status: Symbol).returns(T.attached_class) }
        def self.new(
          # The operation may have succeeded, failed, or been cancelled.
          status: :OK
        )
        end

        sig { override.returns({ status: Symbol }) }
        def to_hash
        end
      end

      sig do
        override.returns(T::Array[Turbopuffer::OperationCancellation::Variants])
      end
      def self.variants
      end
    end
  end
end
