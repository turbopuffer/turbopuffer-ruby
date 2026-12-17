# frozen_string_literal: true

module Turbopuffer
  module Models
    # @see Turbopuffer::Resources::Namespaces#operation
    class Operation < Turbopuffer::Models::OperationSummary
      # @!attribute result
      #   The result of the operation. Present only when the status is finished.
      #
      #   @return [Turbopuffer::Models::OperationResult::Success, Turbopuffer::Models::OperationResult::Error, nil]
      optional :result, union: -> { Turbopuffer::OperationResult }

      # @!method initialize(result: nil)
      #   The current status of an asynchronous operation and its result once finished.
      #
      #   @param result [Turbopuffer::Models::OperationResult::Success, Turbopuffer::Models::OperationResult::Error] The result of the operation. Present only when the status is finished.
    end
  end
end
