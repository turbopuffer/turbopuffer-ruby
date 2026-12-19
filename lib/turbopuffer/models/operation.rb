# frozen_string_literal: true

module Turbopuffer
  module Models
    # @see Turbopuffer::Resources::Namespaces#operation
    class Operation < Turbopuffer::Internal::Type::BaseModel
      # @!attribute token
      #   The token to use when polling the operation.
      #
      #   @return [String]
      required :token, String

      # @!attribute status
      #   The last recorded status. Finished operations may have succeeded or failed.
      #
      #   @return [Symbol, Turbopuffer::Models::Operation::Status]
      required :status, enum: -> { Turbopuffer::Operation::Status }

      # @!attribute type
      #   The kind of operation, such as copy_from_namespace or recall. New types may be
      #   added in the future.
      #
      #   @return [String]
      required :type, String

      # @!attribute finish_time
      #   The time at which the operation finished. Only present for finished operations.
      #
      #   @return [Time, nil]
      optional :finish_time, Time

      # @!attribute progress
      #   A freeform description of the operation's progress. Only running operations may
      #   include this field, and its format may change.
      #
      #   @return [String, nil]
      optional :progress, String

      # @!attribute progress_percent
      #   An estimate of the percentage of work completed, from 0 to 100. Only some
      #   running operations report this field. Check `status` to determine whether the
      #   operation has finished.
      #
      #   @return [Float, nil]
      optional :progress_percent, Float

      # @!attribute result
      #   The result of the operation. Only included when polling a finished operation by
      #   token.
      #
      #   @return [Turbopuffer::Models::OperationResult::Success, Turbopuffer::Models::OperationResult::Error, nil]
      optional :result, union: -> { Turbopuffer::OperationResult }

      # @!attribute start_time
      #   The time at which the operation started.
      #
      #   @return [Time, nil]
      optional :start_time, Time

      # @!method initialize(token:, status:, type:, finish_time: nil, progress: nil, progress_percent: nil, result: nil, start_time: nil)
      #   Some parameter documentations has been truncated, see
      #   {Turbopuffer::Models::Operation} for more details.
      #
      #   The current status of an asynchronous operation in a namespace.
      #
      #   @param token [String] The token to use when polling the operation.
      #
      #   @param status [Symbol, Turbopuffer::Models::Operation::Status] The last recorded status. Finished operations may have succeeded or failed.
      #
      #   @param type [String] The kind of operation, such as copy_from_namespace or recall. New types may be a
      #
      #   @param finish_time [Time] The time at which the operation finished. Only present for finished operations.
      #
      #   @param progress [String] A freeform description of the operation's progress. Only running operations may
      #
      #   @param progress_percent [Float] An estimate of the percentage of work completed, from 0 to 100. Only some runnin
      #
      #   @param result [Turbopuffer::Models::OperationResult::Success, Turbopuffer::Models::OperationResult::Error] The result of the operation. Only included when polling a finished operation by
      #
      #   @param start_time [Time] The time at which the operation started.

      # The last recorded status. Finished operations may have succeeded or failed.
      #
      # @see Turbopuffer::Models::Operation#status
      module Status
        extend Turbopuffer::Internal::Type::Enum

        RUNNING = :running
        FINISHED = :finished

        # @!method self.values
        #   @return [Array<Symbol>]
      end
    end
  end
end
