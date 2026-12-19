# frozen_string_literal: true

module Turbopuffer
  module Models
    # The response to a request to cancel an asynchronous operation.
    #
    # @see Turbopuffer::Resources::Namespaces#cancel_copy_from
    module OperationCancellation
      extend Turbopuffer::Internal::Type::Union

      # The cancellation request was accepted (HTTP 202).
      variant -> { Turbopuffer::OperationCancellation::Accepted }

      # The operation has already finished (HTTP 200).
      variant -> { Turbopuffer::OperationCancellation::Finished }

      class Accepted < Turbopuffer::Internal::Type::BaseModel
        # @!attribute token
        #   The original operation token. Use it to poll for the final result.
        #
        #   @return [String]
        required :token, String

        # @!method initialize(token:)
        #   The cancellation request was accepted (HTTP 202).
        #
        #   @param token [String] The original operation token. Use it to poll for the final result.
      end

      class Finished < Turbopuffer::Internal::Type::BaseModel
        # @!attribute status
        #   The operation may have succeeded, failed, or been cancelled.
        #
        #   @return [Symbol, :OK]
        required :status, const: :OK

        # @!method initialize(status: :OK)
        #   The operation has already finished (HTTP 200).
        #
        #   @param status [Symbol, :OK] The operation may have succeeded, failed, or been cancelled.
      end

      # @!method self.variants
      #   @return [Array(Turbopuffer::Models::OperationCancellation::Accepted, Turbopuffer::Models::OperationCancellation::Finished)]
    end
  end
end
