# frozen_string_literal: true

module Turbopuffer
  module Models
    # The response to a request to cancel a copy.
    #
    # @see Turbopuffer::Resources::Namespaces#cancel_copy_from
    module CopyFromNamespaceCancellation
      extend Turbopuffer::Internal::Type::Union

      # The cancellation request was accepted (HTTP 202).
      variant -> { Turbopuffer::CopyFromNamespaceCancellation::Accepted }

      # The copy had already finished (HTTP 200).
      variant -> { Turbopuffer::CopyFromNamespaceCancellation::Finished }

      class Accepted < Turbopuffer::Internal::Type::BaseModel
        # @!attribute token
        #   The original copy token. Use it to poll for the final result.
        #
        #   @return [String]
        required :token, String

        # @!method initialize(token:)
        #   The cancellation request was accepted (HTTP 202).
        #
        #   @param token [String] The original copy token. Use it to poll for the final result.
      end

      class Finished < Turbopuffer::Internal::Type::BaseModel
        # @!attribute status
        #   The cancellation request had no effect.
        #
        #   @return [Symbol, :OK]
        required :status, const: :OK

        # @!method initialize(status: :OK)
        #   The copy had already finished (HTTP 200).
        #
        #   @param status [Symbol, :OK] The cancellation request had no effect.
      end

      # @!method self.variants
      #   @return [Array(Turbopuffer::Models::CopyFromNamespaceCancellation::Accepted, Turbopuffer::Models::CopyFromNamespaceCancellation::Finished)]
    end
  end
end
