# typed: strong

module Turbopuffer
  module Models
    class OperationSummary < Turbopuffer::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(Turbopuffer::OperationSummary, Turbopuffer::Internal::AnyHash)
        end

      # The token to use when polling the operation.
      sig { returns(String) }
      attr_accessor :token

      # The time at which the operation started.
      sig { returns(Time) }
      attr_accessor :start_time

      # The last recorded status. Finished operations may have succeeded or failed.
      sig { returns(Turbopuffer::OperationSummary::Status::TaggedSymbol) }
      attr_accessor :status

      # The kind of operation, such as copy_from_namespace or recall.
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

      # A summary of an asynchronous operation in a namespace.
      sig do
        params(
          token: String,
          start_time: Time,
          status: Turbopuffer::OperationSummary::Status::OrSymbol,
          type: String,
          finish_time: Time,
          progress: String
        ).returns(T.attached_class)
      end
      def self.new(
        # The token to use when polling the operation.
        token:,
        # The time at which the operation started.
        start_time:,
        # The last recorded status. Finished operations may have succeeded or failed.
        status:,
        # The kind of operation, such as copy_from_namespace or recall.
        type:,
        # The time at which the operation finished. Only present for finished operations.
        finish_time: nil,
        # A freeform description of the operation's progress. Only running operations may
        # include this field, and its format may change.
        progress: nil
      )
      end

      sig do
        override.returns(
          {
            token: String,
            start_time: Time,
            status: Turbopuffer::OperationSummary::Status::TaggedSymbol,
            type: String,
            finish_time: Time,
            progress: String
          }
        )
      end
      def to_hash
      end

      # The last recorded status. Finished operations may have succeeded or failed.
      module Status
        extend Turbopuffer::Internal::Type::Enum

        TaggedSymbol =
          T.type_alias { T.all(Symbol, Turbopuffer::OperationSummary::Status) }
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        RUNNING =
          T.let(:running, Turbopuffer::OperationSummary::Status::TaggedSymbol)
        FINISHED =
          T.let(:finished, Turbopuffer::OperationSummary::Status::TaggedSymbol)

        sig do
          override.returns(
            T::Array[Turbopuffer::OperationSummary::Status::TaggedSymbol]
          )
        end
        def self.values
        end
      end
    end
  end
end
