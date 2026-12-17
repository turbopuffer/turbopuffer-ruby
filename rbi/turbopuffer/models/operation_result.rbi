# typed: strong

module Turbopuffer
  module Models
    # The result of a finished asynchronous operation.
    module OperationResult
      extend Turbopuffer::Internal::Type::Union

      Variants =
        T.type_alias do
          T.any(
            Turbopuffer::OperationResult::Success,
            Turbopuffer::OperationResult::Error
          )
        end

      class Success < Turbopuffer::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Turbopuffer::OperationResult::Success,
              Turbopuffer::Internal::AnyHash
            )
          end

        # The response body for the operation. Its shape depends on the operation type.
        sig { returns(T.anything) }
        attr_accessor :success

        # The operation succeeded.
        sig { params(success: T.anything).returns(T.attached_class) }
        def self.new(
          # The response body for the operation. Its shape depends on the operation type.
          success:
        )
        end

        sig { override.returns({ success: T.anything }) }
        def to_hash
        end
      end

      class Error < Turbopuffer::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Turbopuffer::OperationResult::Error,
              Turbopuffer::Internal::AnyHash
            )
          end

        # The error of an asynchronous operation that failed.
        sig { returns(Turbopuffer::OperationError) }
        attr_reader :error

        sig { params(error: Turbopuffer::OperationError::OrHash).void }
        attr_writer :error

        # The operation failed.
        sig do
          params(error: Turbopuffer::OperationError::OrHash).returns(
            T.attached_class
          )
        end
        def self.new(
          # The error of an asynchronous operation that failed.
          error:
        )
        end

        sig { override.returns({ error: Turbopuffer::OperationError }) }
        def to_hash
        end
      end

      sig { override.returns(T::Array[Turbopuffer::OperationResult::Variants]) }
      def self.variants
      end
    end
  end
end
