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

        # @!attribute progress
        #   A freeform description of the operation's progress. May be absent, and its
        #   format may change.
        #
        #   @return [String, nil]
        optional :progress, String

        # @!attribute progress_percent
        #   Percentage of work completed. May be absent.
        #
        #   @return [Integer, nil]
        optional :progress_percent, Integer

        # @!attribute progress_stages
        #   Maps each stage name to its percentage of work completed. The server emits
        #   stages in execution order. Some JSON clients may not preserve this order. May be
        #   present without progress_percent.
        #
        #   @return [Hash{Symbol=>Integer}, nil]
        optional :progress_stages, Turbopuffer::Internal::Type::HashOf[Integer]

        # @!method initialize(start_time:, progress: nil, progress_percent: nil, progress_stages: nil, status: :running)
        #   Some parameter documentations has been truncated, see
        #   {Turbopuffer::Models::CopyFromNamespaceOperation::Running} for more details.
        #
        #   The copy is still in progress.
        #
        #   @param start_time [Time] The time at which the operation started.
        #
        #   @param progress [String] A freeform description of the operation's progress. May be absent, and its forma
        #
        #   @param progress_percent [Integer] Percentage of work completed. May be absent.
        #
        #   @param progress_stages [Hash{Symbol=>Integer}] Maps each stage name to its percentage of work completed. The server emits stage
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

        # @!method initialize(finish_time:, result:, start_time:, status: :finished)
        #   The copy has finished, successfully or not.
        #
        #   @param finish_time [Time] The time at which the operation finished.
        #
        #   @param result [Turbopuffer::Models::CopyFromNamespaceOperationResult::Success, Turbopuffer::Models::CopyFromNamespaceOperationResult::Error] The result of the copy.
        #
        #   @param start_time [Time] The time at which the operation started.
        #
        #   @param status [Symbol, :finished]
      end

      # @!method self.variants
      #   @return [Array(Turbopuffer::Models::CopyFromNamespaceOperation::Running, Turbopuffer::Models::CopyFromNamespaceOperation::Finished)]
    end
  end
end
