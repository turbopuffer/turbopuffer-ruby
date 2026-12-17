# typed: strong

module Turbopuffer
  module Models
    class Operation < Turbopuffer::Models::OperationSummary
      OrHash =
        T.type_alias do
          T.any(Turbopuffer::Operation, Turbopuffer::Internal::AnyHash)
        end

      # The result of the operation. Present only when the status is finished.
      sig do
        returns(
          T.nilable(
            T.any(
              Turbopuffer::OperationResult::Success,
              Turbopuffer::OperationResult::Error
            )
          )
        )
      end
      attr_reader :result

      sig do
        params(
          result:
            T.any(
              Turbopuffer::OperationResult::Success::OrHash,
              Turbopuffer::OperationResult::Error::OrHash
            )
        ).void
      end
      attr_writer :result

      # The current status of an asynchronous operation and its result once finished.
      sig do
        params(
          result:
            T.any(
              Turbopuffer::OperationResult::Success::OrHash,
              Turbopuffer::OperationResult::Error::OrHash
            )
        ).returns(T.attached_class)
      end
      def self.new(
        # The result of the operation. Present only when the status is finished.
        result: nil
      )
      end

      sig do
        override.returns(
          {
            result:
              T.any(
                Turbopuffer::OperationResult::Success,
                Turbopuffer::OperationResult::Error
              )
          }
        )
      end
      def to_hash
      end
    end
  end
end
