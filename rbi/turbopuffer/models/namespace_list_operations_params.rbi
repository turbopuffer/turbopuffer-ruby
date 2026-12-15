# typed: strong

module Turbopuffer
  module Models
    class NamespaceListOperationsParams < Turbopuffer::Internal::Type::BaseModel
      extend Turbopuffer::Internal::Type::RequestParameters::Converter
      include Turbopuffer::Internal::Type::RequestParameters

      OrHash =
        T.type_alias do
          T.any(
            Turbopuffer::NamespaceListOperationsParams,
            Turbopuffer::Internal::AnyHash
          )
        end

      sig { returns(T.nilable(String)) }
      attr_reader :namespace

      sig { params(namespace: String).void }
      attr_writer :namespace

      # Pass next_cursor from the previous response to retrieve the next page.
      sig { returns(T.nilable(String)) }
      attr_reader :cursor

      sig { params(cursor: String).void }
      attr_writer :cursor

      # The maximum number of operations to return per page.
      sig { returns(T.nilable(Integer)) }
      attr_reader :page_size

      sig { params(page_size: Integer).void }
      attr_writer :page_size

      sig do
        params(
          namespace: String,
          cursor: String,
          page_size: Integer,
          request_options: Turbopuffer::RequestOptions::OrHash
        ).returns(T.attached_class)
      end
      def self.new(
        namespace: nil,
        # Pass next_cursor from the previous response to retrieve the next page.
        cursor: nil,
        # The maximum number of operations to return per page.
        page_size: nil,
        request_options: {}
      )
      end

      sig do
        override.returns(
          {
            namespace: String,
            cursor: String,
            page_size: Integer,
            request_options: Turbopuffer::RequestOptions
          }
        )
      end
      def to_hash
      end
    end
  end
end
