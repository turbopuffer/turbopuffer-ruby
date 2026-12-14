# frozen_string_literal: true

module Turbopuffer
  module Models
    # The tokenizer to use for full-text search on an attribute. Defaults to `word_v4`
    # for new namespaces.
    module Tokenizer
      extend Turbopuffer::Internal::Type::Enum

      # Tokenize text yourself. Only valid on `[]string` attributes, where each string is one token.
      PRE_TOKENIZED_ARRAY = :pre_tokenized_array

      # Like `word_v1`, but discards emoji.
      WORD_V0 = :word_v0

      # Like `word_v2`, but treats ideographic characters as alphanumeric and classifies characters by Unicode v10.0.
      WORD_V1 = :word_v1

      # Forms tokens from ideographic characters, runs of alphanumeric characters, and emoji, classified by Unicode v16.0.
      WORD_V2 = :word_v2

      # Splits words using Unicode text segmentation rules (UAX
      WORD_V3 = :word_v3

      # Like `word_v3`, but faster and with fixes for some edge cases. The default for new namespaces.
      WORD_V4 = :word_v4

      # Splits text on whitespace, keeping punctuation in tokens. Doesn't support `stemming` or `remove_stopwords`.
      WHITESPACE = :whitespace

      # Dictionary-based segmentation for Chinese.
      SMARTCN = :smartcn

      # Dictionary-based segmentation for Japanese.
      KUROMOJI = :kuromoji

      # Dictionary-based segmentation for Korean.
      NORI = :nori

      # @!method self.values
      #   @return [Array<Symbol>]
    end
  end
end
