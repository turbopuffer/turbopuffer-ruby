# typed: strong

module Turbopuffer
  module Models
    # The tokenizer to use for full-text search on an attribute. Defaults to `word_v4`
    # for new namespaces.
    module Tokenizer
      extend Turbopuffer::Internal::Type::Enum

      TaggedSymbol = T.type_alias { T.all(Symbol, Turbopuffer::Tokenizer) }
      OrSymbol = T.type_alias { T.any(Symbol, String) }

      # Tokenize text yourself. Only valid on `[]string` attributes, where each string is one token.
      PRE_TOKENIZED_ARRAY =
        T.let(:pre_tokenized_array, Turbopuffer::Tokenizer::TaggedSymbol)

      # Like `word_v1`, but discards emoji.
      WORD_V0 = T.let(:word_v0, Turbopuffer::Tokenizer::TaggedSymbol)

      # Like `word_v2`, but treats ideographic characters as alphanumeric and classifies characters by Unicode v10.0.
      WORD_V1 = T.let(:word_v1, Turbopuffer::Tokenizer::TaggedSymbol)

      # Forms tokens from ideographic characters, runs of alphanumeric characters, and emoji, classified by Unicode v16.0.
      WORD_V2 = T.let(:word_v2, Turbopuffer::Tokenizer::TaggedSymbol)

      # Splits words using Unicode text segmentation rules (UAX
      WORD_V3 = T.let(:word_v3, Turbopuffer::Tokenizer::TaggedSymbol)

      # Like `word_v3`, but faster and with fixes for some edge cases. The default for new namespaces.
      WORD_V4 = T.let(:word_v4, Turbopuffer::Tokenizer::TaggedSymbol)

      # Splits text on whitespace, keeping punctuation in tokens. Doesn't support `stemming` or `remove_stopwords`.
      WHITESPACE = T.let(:whitespace, Turbopuffer::Tokenizer::TaggedSymbol)

      # Dictionary-based segmentation for Chinese.
      SMARTCN = T.let(:smartcn, Turbopuffer::Tokenizer::TaggedSymbol)

      # Dictionary-based segmentation for Japanese.
      KUROMOJI = T.let(:kuromoji, Turbopuffer::Tokenizer::TaggedSymbol)

      # Dictionary-based segmentation for Korean.
      NORI = T.let(:nori, Turbopuffer::Tokenizer::TaggedSymbol)

      sig { override.returns(T::Array[Turbopuffer::Tokenizer::TaggedSymbol]) }
      def self.values
      end
    end
  end
end
