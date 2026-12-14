# frozen_string_literal: true

module Turbopuffer
  module Models
    # The units to report highlighted fragment offsets in.
    module HighlightOffsetUnits
      extend Turbopuffer::Internal::Type::Enum

      # Offsets in UTF-8 bytes. Matches strings in Rust and Go.
      UTF_8 = :"utf-8"

      # Offsets in UTF-16 code units. Matches strings in JavaScript and Java.
      UTF_16 = :"utf-16"

      # Offsets in Unicode code points. Matches strings in Python.
      CODEPOINTS = :codepoints

      # @!method self.values
      #   @return [Array<Symbol>]
    end
  end
end
