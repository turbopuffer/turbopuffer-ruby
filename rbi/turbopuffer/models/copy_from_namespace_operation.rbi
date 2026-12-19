# typed: strong

module Turbopuffer
  module Models
    # The current status of a copy operation.
    module CopyFromNamespaceOperation
      extend Turbopuffer::Internal::Type::Union

      Variants =
        T.type_alias do
          T.any(
            Turbopuffer::CopyFromNamespaceOperation::Running,
            Turbopuffer::CopyFromNamespaceOperation::Finished
          )
        end

      class Running < Turbopuffer::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Turbopuffer::CopyFromNamespaceOperation::Running,
              Turbopuffer::Internal::AnyHash
            )
          end

        # The time at which the operation started.
        sig { returns(Time) }
        attr_accessor :start_time

        sig { returns(Symbol) }
        attr_accessor :status

        # The token to use when polling the operation.
        sig { returns(T.nilable(String)) }
        attr_reader :token

        sig { params(token: String).void }
        attr_writer :token

        # A freeform description of the operation's progress. May be absent, and its
        # format may change.
        sig { returns(T.nilable(String)) }
        attr_reader :progress

        sig { params(progress: String).void }
        attr_writer :progress

        # A best-effort estimation of the percentage of work completed, from 0 to 100. May
        # not be present.
        sig { returns(T.nilable(Float)) }
        attr_reader :progress_percent

        sig { params(progress_percent: Float).void }
        attr_writer :progress_percent

        # The kind of operation. Always copy_from_namespace for copies.
        sig { returns(T.nilable(String)) }
        attr_reader :type

        sig { params(type: String).void }
        attr_writer :type

        # The copy is still in progress.
        sig do
          params(
            start_time: Time,
            token: String,
            progress: String,
            progress_percent: Float,
            type: String,
            status: Symbol
          ).returns(T.attached_class)
        end
        def self.new(
          # The time at which the operation started.
          start_time:,
          # The token to use when polling the operation.
          token: nil,
          # A freeform description of the operation's progress. May be absent, and its
          # format may change.
          progress: nil,
          # A best-effort estimation of the percentage of work completed, from 0 to 100. May
          # not be present.
          progress_percent: nil,
          # The kind of operation. Always copy_from_namespace for copies.
          type: nil,
          status: :running
        )
        end

        sig do
          override.returns(
            {
              start_time: Time,
              status: Symbol,
              token: String,
              progress: String,
              progress_percent: Float,
              type: String
            }
          )
        end
        def to_hash
        end
      end

      class Finished < Turbopuffer::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Turbopuffer::CopyFromNamespaceOperation::Finished,
              Turbopuffer::Internal::AnyHash
            )
          end

        # The time at which the operation finished.
        sig { returns(Time) }
        attr_accessor :finish_time

        # The result of the copy.
        sig { returns(Turbopuffer::CopyFromNamespaceOperationResult::Variants) }
        attr_accessor :result

        # The time at which the operation started.
        sig { returns(Time) }
        attr_accessor :start_time

        sig { returns(Symbol) }
        attr_accessor :status

        # The token to use when polling the operation.
        sig { returns(T.nilable(String)) }
        attr_reader :token

        sig { params(token: String).void }
        attr_writer :token

        # The kind of operation. Always copy_from_namespace for copies.
        sig { returns(T.nilable(String)) }
        attr_reader :type

        sig { params(type: String).void }
        attr_writer :type

        # The copy has finished, successfully or not.
        sig do
          params(
            finish_time: Time,
            result:
              T.any(
                Turbopuffer::CopyFromNamespaceOperationResult::Success::OrHash,
                Turbopuffer::CopyFromNamespaceOperationResult::Error::OrHash
              ),
            start_time: Time,
            token: String,
            type: String,
            status: Symbol
          ).returns(T.attached_class)
        end
        def self.new(
          # The time at which the operation finished.
          finish_time:,
          # The result of the copy.
          result:,
          # The time at which the operation started.
          start_time:,
          # The token to use when polling the operation.
          token: nil,
          # The kind of operation. Always copy_from_namespace for copies.
          type: nil,
          status: :finished
        )
        end

        sig do
          override.returns(
            {
              finish_time: Time,
              result: Turbopuffer::CopyFromNamespaceOperationResult::Variants,
              start_time: Time,
              status: Symbol,
              token: String,
              type: String
            }
          )
        end
        def to_hash
        end
      end

      sig do
        override.returns(
          T::Array[Turbopuffer::CopyFromNamespaceOperation::Variants]
        )
      end
      def self.variants
      end
    end
  end
end
