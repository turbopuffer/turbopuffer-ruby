# frozen_string_literal: true

module Turbopuffer
  module Models
    # The current status of a copy operation.
    #
    # @see Turbopuffer::Resources::Namespaces#poll_copy_from
    module CopyFromNamespaceOperation
      extend Turbopuffer::Internal::Type::Union

      discriminator :status

      # The copy is still in progress.
      variant :running, -> { Turbopuffer::CopyFromNamespaceOperation::Running }

      # The copy has finished, successfully or not.
      variant :finished, -> { Turbopuffer::CopyFromNamespaceOperation::Finished }

      class Running < Turbopuffer::Internal::Type::BaseModel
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
        #
        #   @return [Symbol, :running]
        required :status, const: :running

        # @!attribute type
        #   The kind of operation identified by the token.
        #
        #   @return [String]
        required :type, String

        # @!attribute progress
        #   A freeform description of the operation's progress. May be absent, and its
        #   format may change.
        #
        #   @return [String, nil]
        optional :progress, String

        # @!method initialize(token:, start_time:, type:, progress: nil, status: :running)
        #   Some parameter documentations has been truncated, see
        #   {Turbopuffer::Models::CopyFromNamespaceOperation::Running} for more details.
        #
        #   The copy is still in progress.
        #
        #   @param token [String] The token to use when polling the operation.
        #
        #   @param start_time [Time] The time at which the operation started.
        #
        #   @param type [String] The kind of operation identified by the token.
        #
        #   @param progress [String] A freeform description of the operation's progress. May be absent, and its forma
        #
        #   @param status [Symbol, :running]
      end

      class Finished < Turbopuffer::Internal::Type::BaseModel
        # @!attribute token
        #   The token to use when polling the operation.
        #
        #   @return [String]
        required :token, String

        # @!attribute finish_time
        #   The time at which the operation finished.
        #
        #   @return [Time]
        required :finish_time, Time

        # @!attribute result
        #   The result of the copy.
        #
        #   @return [Turbopuffer::Models::CopyFromNamespaceOperationResult::Success, Turbopuffer::Models::CopyFromNamespaceOperationResult::Error]
        required :result, union: -> { Turbopuffer::CopyFromNamespaceOperationResult }

        # @!attribute start_time
        #   The time at which the operation started.
        #
        #   @return [Time]
        required :start_time, Time

        # @!attribute status
        #
        #   @return [Symbol, :finished]
        required :status, const: :finished

        # @!attribute type
        #   The kind of operation identified by the token.
        #
        #   @return [String]
        required :type, String

        # @!method initialize(token:, finish_time:, result:, start_time:, type:, status: :finished)
        #   The copy has finished, successfully or not.
        #
        #   @param token [String] The token to use when polling the operation.
        #
        #   @param finish_time [Time] The time at which the operation finished.
        #
        #   @param result [Turbopuffer::Models::CopyFromNamespaceOperationResult::Success, Turbopuffer::Models::CopyFromNamespaceOperationResult::Error] The result of the copy.
        #
        #   @param start_time [Time] The time at which the operation started.
        #
        #   @param type [String] The kind of operation identified by the token.
        #
        #   @param status [Symbol, :finished]
      end

      # @!method self.variants
      #   @return [Array(Turbopuffer::Models::CopyFromNamespaceOperation::Running, Turbopuffer::Models::CopyFromNamespaceOperation::Finished)]
    end
  end
end
