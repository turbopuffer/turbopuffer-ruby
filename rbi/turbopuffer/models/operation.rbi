# typed: strong

module Turbopuffer
  module Models
    class Operation < Turbopuffer::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(Turbopuffer::Operation, Turbopuffer::Internal::AnyHash)
        end

      # The token to use when polling the operation.
      sig { returns(String) }
      attr_accessor :token

      # The last recorded status. Finished operations may have succeeded or failed.
      sig { returns(Turbopuffer::Operation::Status::TaggedSymbol) }
      attr_accessor :status

      # The kind of operation, such as copy_from_namespace or recall. New types may be
      # added in the future.
      sig { returns(String) }
      attr_accessor :type

      # The time at which the operation finished. Only present for finished operations.
      sig { returns(T.nilable(Time)) }
      attr_reader :finish_time

      sig { params(finish_time: Time).void }
      attr_writer :finish_time

      # A freeform description of the operation's progress. Only running operations may
      # include this field, and its format may change.
      sig { returns(T.nilable(String)) }
      attr_reader :progress

      sig { params(progress: String).void }
      attr_writer :progress

      # An estimate of the percentage of work completed, from 0 to 100. Only some
      # running operations report this field. Check `status` to determine whether the
      # operation has finished.
      sig { returns(T.nilable(Float)) }
      attr_reader :progress_percent

      sig { params(progress_percent: Float).void }
      attr_writer :progress_percent

      # The result of the operation. Only included when polling a finished operation by
      # token.
      sig { returns(T.nilable(Turbopuffer::OperationResult::Variants)) }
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

      # The time at which the operation started.
      sig { returns(T.nilable(Time)) }
      attr_reader :start_time

      sig { params(start_time: Time).void }
      attr_writer :start_time

      # The current status of an asynchronous operation in a namespace.
      sig do
        params(
          token: String,
          status: Turbopuffer::Operation::Status::OrSymbol,
          type: String,
          finish_time: Time,
          progress: String,
          progress_percent: Float,
          result:
            T.any(
              Turbopuffer::OperationResult::Success::OrHash,
              Turbopuffer::OperationResult::Error::OrHash
            ),
          start_time: Time
        ).returns(T.attached_class)
      end
      def self.new(
        # The token to use when polling the operation.
        token:,
        # The last recorded status. Finished operations may have succeeded or failed.
        status:,
        # The kind of operation, such as copy_from_namespace or recall. New types may be
        # added in the future.
        type:,
        # The time at which the operation finished. Only present for finished operations.
        finish_time: nil,
        # A freeform description of the operation's progress. Only running operations may
        # include this field, and its format may change.
        progress: nil,
        # An estimate of the percentage of work completed, from 0 to 100. Only some
        # running operations report this field. Check `status` to determine whether the
        # operation has finished.
        progress_percent: nil,
        # The result of the operation. Only included when polling a finished operation by
        # token.
        result: nil,
        # The time at which the operation started.
        start_time: nil
      )
      end

      sig do
        override.returns(
          {
            token: String,
            status: Turbopuffer::Operation::Status::TaggedSymbol,
            type: String,
            finish_time: Time,
            progress: String,
            progress_percent: Float,
            result: Turbopuffer::OperationResult::Variants,
            start_time: Time
          }
        )
      end
      def to_hash
      end

      # The last recorded status. Finished operations may have succeeded or failed.
      module Status
        extend Turbopuffer::Internal::Type::Enum

        TaggedSymbol =
          T.type_alias { T.all(Symbol, Turbopuffer::Operation::Status) }
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        RUNNING = T.let(:running, Turbopuffer::Operation::Status::TaggedSymbol)
        FINISHED =
          T.let(:finished, Turbopuffer::Operation::Status::TaggedSymbol)

        sig do
          override.returns(
            T::Array[Turbopuffer::Operation::Status::TaggedSymbol]
          )
        end
        def self.values
        end
      end
    end
  end
end
