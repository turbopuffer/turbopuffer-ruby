# frozen_string_literal: true

module Turbopuffer
  module Models
    # The result of a finished asynchronous operation.
    module OperationResult
      extend Turbopuffer::Internal::Type::Union

      # The operation succeeded.
      variant -> { Turbopuffer::OperationResult::Success }

      # The operation failed.
      variant -> { Turbopuffer::OperationResult::Error }

      class Success < Turbopuffer::Internal::Type::BaseModel
        # @!attribute success
        #   The response body for the operation. Its shape depends on the operation type.
        #
        #   @return [Object]
        required :success, Turbopuffer::Internal::Type::Unknown

        # @!method initialize(success:)
        #   The operation succeeded.
        #
        #   @param success [Object] The response body for the operation. Its shape depends on the operation type.
      end

      class Error < Turbopuffer::Internal::Type::BaseModel
        # @!attribute error
        #   The error of an asynchronous operation that failed.
        #
        #   @return [Turbopuffer::Models::OperationError]
        required :error, -> { Turbopuffer::OperationError }

        # @!method initialize(error:)
        #   The operation failed.
        #
        #   @param error [Turbopuffer::Models::OperationError] The error of an asynchronous operation that failed.
      end

      # @!method self.variants
      #   @return [Array(Turbopuffer::Models::OperationResult::Success, Turbopuffer::Models::OperationResult::Error)]
    end
  end
end
