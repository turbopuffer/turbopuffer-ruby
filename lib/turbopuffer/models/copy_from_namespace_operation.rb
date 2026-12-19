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
        # @!attribute start_time
        #   The time at which the operation started.
        #
        #   @return [Time]
        required :start_time, Time

        # @!attribute status
        #
        #   @return [Symbol, :running]
        required :status, const: :running

        # @!attribute token
        #   The token to use when polling the operation.
        #
        #   @return [String, nil]
        optional :token, String

        # @!attribute progress
        #   A freeform description of the operation's progress. May be absent, and its
        #   format may change.
        #
        #   @return [String, nil]
        optional :progress, String

        # @!attribute progress_percent
        #   A best-effort estimation of the percentage of work completed, from 0 to 100. May
        #   not be present.
        #
        #   @return [Float, nil]
        optional :progress_percent, Float

        # @!attribute type
        #   The kind of operation. Always copy_from_namespace for copies.
        #
        #   @return [String, nil]
        optional :type, String

        # @!method initialize(start_time:, token: nil, progress: nil, progress_percent: nil, type: nil, status: :running)
        #   Some parameter documentations has been truncated, see
        #   {Turbopuffer::Models::CopyFromNamespaceOperation::Running} for more details.
        #
        #   The copy is still in progress.
        #
        #   @param start_time [Time] The time at which the operation started.
        #
        #   @param token [String] The token to use when polling the operation.
        #
        #   @param progress [String] A freeform description of the operation's progress. May be absent, and its forma
        #
        #   @param progress_percent [Float] A best-effort estimation of the percentage of work completed, from 0 to 100. May
        #
        #   @param type [String] The kind of operation. Always copy_from_namespace for copies.
        #
        #   @param status [Symbol, :running]
      end

      class Finished < Turbopuffer::Internal::Type::BaseModel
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

        # @!attribute token
        #   The token to use when polling the operation.
        #
        #   @return [String, nil]
        optional :token, String

        # @!attribute type
        #   The kind of operation. Always copy_from_namespace for copies.
        #
        #   @return [String, nil]
        optional :type, String

        # @!method initialize(finish_time:, result:, start_time:, token: nil, type: nil, status: :finished)
        #   The copy has finished, successfully or not.
        #
        #   @param finish_time [Time] The time at which the operation finished.
        #
        #   @param result [Turbopuffer::Models::CopyFromNamespaceOperationResult::Success, Turbopuffer::Models::CopyFromNamespaceOperationResult::Error] The result of the copy.
        #
        #   @param start_time [Time] The time at which the operation started.
        #
        #   @param token [String] The token to use when polling the operation.
        #
        #   @param type [String] The kind of operation. Always copy_from_namespace for copies.
        #
        #   @param status [Symbol, :finished]
      end

      # @!method self.variants
      #   @return [Array(Turbopuffer::Models::CopyFromNamespaceOperation::Running, Turbopuffer::Models::CopyFromNamespaceOperation::Finished)]
    end
  end
end
