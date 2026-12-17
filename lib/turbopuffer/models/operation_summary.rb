# frozen_string_literal: true

module Turbopuffer
  module Models
    # @see Turbopuffer::Resources::Namespaces#operations
    class OperationSummary < Turbopuffer::Internal::Type::BaseModel
      # @!attribute token
      #   The token to use when polling the operation.
      #
      #   @return [String]
      required :token, String

      # @!attribute start_time
      #   The time at which the operation started.
      #
      #   @return [Time]
      required :start_time, Time

      # @!attribute status
      #   The last recorded status. Finished operations may have succeeded or failed.
      #
      #   @return [Symbol, Turbopuffer::Models::OperationSummary::Status]
      required :status, enum: -> { Turbopuffer::OperationSummary::Status }

      # @!attribute type
      #   The kind of operation, such as copy_from_namespace or recall.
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

      # @!method initialize(token:, start_time:, status:, type:, finish_time: nil, progress: nil)
      #   Some parameter documentations has been truncated, see
      #   {Turbopuffer::Models::OperationSummary} for more details.
      #
      #   A summary of an asynchronous operation in a namespace.
      #
      #   @param token [String] The token to use when polling the operation.
      #
      #   @param start_time [Time] The time at which the operation started.
      #
      #   @param status [Symbol, Turbopuffer::Models::OperationSummary::Status] The last recorded status. Finished operations may have succeeded or failed.
      #
      #   @param type [String] The kind of operation, such as copy_from_namespace or recall.
      #
      #   @param finish_time [Time] The time at which the operation finished. Only present for finished operations.
      #
      #   @param progress [String] A freeform description of the operation's progress. Only running operations may

      # The last recorded status. Finished operations may have succeeded or failed.
      #
      # @see Turbopuffer::Models::OperationSummary#status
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
