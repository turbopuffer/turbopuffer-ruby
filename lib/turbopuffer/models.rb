# frozen_string_literal: true

module Turbopuffer
  [Turbopuffer::Internal::Type::BaseModel, *Turbopuffer::Internal::Type::BaseModel.subclasses].each do |cls|
    cls.define_sorbet_constant!(:OrHash) { T.type_alias { T.any(cls, Turbopuffer::Internal::AnyHash) } }
  end

  Turbopuffer::Internal::Util.walk_namespaces(Turbopuffer::Models).each do |mod|
    case mod
    in Turbopuffer::Internal::Type::Enum | Turbopuffer::Internal::Type::Union
      mod.constants.each do |name|
        case mod.const_get(name)
        in true | false
          mod.define_sorbet_constant!(:TaggedBoolean) { T.type_alias { T::Boolean } }
          mod.define_sorbet_constant!(:OrBoolean) { T.type_alias { T::Boolean } }
        in Integer
          mod.define_sorbet_constant!(:TaggedInteger) { T.type_alias { Integer } }
          mod.define_sorbet_constant!(:OrInteger) { T.type_alias { Integer } }
        in Float
          mod.define_sorbet_constant!(:TaggedFloat) { T.type_alias { Float } }
          mod.define_sorbet_constant!(:OrFloat) { T.type_alias { Float } }
        in Symbol
          mod.define_sorbet_constant!(:TaggedSymbol) { T.type_alias { Symbol } }
          mod.define_sorbet_constant!(:OrSymbol) { T.type_alias { T.any(Symbol, String) } }
        else
        end
      end
    else
    end
  end

  Turbopuffer::Internal::Util.walk_namespaces(Turbopuffer::Models)
                             .lazy
                             .grep(Turbopuffer::Internal::Type::Union)
                             .each do |mod|
    const = :Variants
    next if mod.sorbet_constant_defined?(const)

    mod.define_sorbet_constant!(const) { T.type_alias { mod.to_sorbet_type } }
  end

  # @type [Turbopuffer::Internal::Type::Converter]
  AggregationGroup = Turbopuffer::Models::AggregationGroup

  AttributeEmbed = Turbopuffer::Models::AttributeEmbed

  AttributeEmbedConfig = Turbopuffer::Models::AttributeEmbedConfig

  AttributeSchema = Turbopuffer::Models::AttributeSchema

  AttributeSchemaConfig = Turbopuffer::Models::AttributeSchemaConfig

  AttributeSchemaDrop = Turbopuffer::Models::AttributeSchemaDrop

  AttributeType = Turbopuffer::Models::AttributeType

  Bm25ClauseParams = Turbopuffer::Models::Bm25ClauseParams

  BranchFromNamespaceParams = Turbopuffer::Models::BranchFromNamespaceParams

  ClientNamespacesParams = Turbopuffer::Models::ClientNamespacesParams

  Columns = Turbopuffer::Models::Columns

  ContainsAllTokensFilterParams = Turbopuffer::Models::ContainsAllTokensFilterParams

  ContainsAnyTokenFilterParams = Turbopuffer::Models::ContainsAnyTokenFilterParams

  CopyFromNamespaceOperation = Turbopuffer::Models::CopyFromNamespaceOperation

  CopyFromNamespaceOperationResult = Turbopuffer::Models::CopyFromNamespaceOperationResult

  CopyFromNamespaceParams = Turbopuffer::Models::CopyFromNamespaceParams

  DecayParams = Turbopuffer::Models::DecayParams

  DistanceMetric = Turbopuffer::Models::DistanceMetric

  EmbedParams = Turbopuffer::Models::EmbedParams

  Encryption = Turbopuffer::Models::Encryption

  FullTextSearch = Turbopuffer::Models::FullTextSearch

  FullTextSearchConfig = Turbopuffer::Models::FullTextSearchConfig

  FuzzyMaxEditDistance = Turbopuffer::Models::FuzzyMaxEditDistance

  FuzzyParams = Turbopuffer::Models::FuzzyParams

  HighlightConfigParams = Turbopuffer::Models::HighlightConfigParams

  HighlightFragmentBy = Turbopuffer::Models::HighlightFragmentBy

  HighlightOffsetUnits = Turbopuffer::Models::HighlightOffsetUnits

  ID = Turbopuffer::Models::ID

  IncludeAttributes = Turbopuffer::Models::IncludeAttributes

  Language = Turbopuffer::Models::Language

  Limit = Turbopuffer::Models::Limit

  NamespaceBranchFromParams = Turbopuffer::Models::NamespaceBranchFromParams

  NamespaceCopyFromParams = Turbopuffer::Models::NamespaceCopyFromParams

  NamespaceDeleteAllParams = Turbopuffer::Models::NamespaceDeleteAllParams

  NamespaceExplainQueryParams = Turbopuffer::Models::NamespaceExplainQueryParams

  NamespaceHintCacheWarmParams = Turbopuffer::Models::NamespaceHintCacheWarmParams

  NamespaceMetadata = Turbopuffer::Models::NamespaceMetadata

  NamespaceMetadataParams = Turbopuffer::Models::NamespaceMetadataParams

  NamespaceMetadataPatch = Turbopuffer::Models::NamespaceMetadataPatch

  NamespaceMultiQueryParams = Turbopuffer::Models::NamespaceMultiQueryParams

  NamespaceOperationParams = Turbopuffer::Models::NamespaceOperationParams

  NamespaceOperationsParams = Turbopuffer::Models::NamespaceOperationsParams

  NamespacePollCopyFromParams = Turbopuffer::Models::NamespacePollCopyFromParams

  NamespaceQueryParams = Turbopuffer::Models::NamespaceQueryParams

  NamespaceRecallParams = Turbopuffer::Models::NamespaceRecallParams

  NamespaceSchemaParams = Turbopuffer::Models::NamespaceSchemaParams

  NamespaceStartCopyFromParams = Turbopuffer::Models::NamespaceStartCopyFromParams

  NamespaceSummary = Turbopuffer::Models::NamespaceSummary

  NamespaceUpdateMetadataParams = Turbopuffer::Models::NamespaceUpdateMetadataParams

  NamespaceUpdateSchemaParams = Turbopuffer::Models::NamespaceUpdateSchemaParams

  NamespaceWriteParams = Turbopuffer::Models::NamespaceWriteParams

  Operation = Turbopuffer::Models::Operation

  OperationError = Turbopuffer::Models::OperationError

  OperationResult = Turbopuffer::Models::OperationResult

  OperationSummary = Turbopuffer::Models::OperationSummary

  PinningConfig = Turbopuffer::Models::PinningConfig

  QueryBilling = Turbopuffer::Models::QueryBilling

  QueryPerformance = Turbopuffer::Models::QueryPerformance

  RerankLimit = Turbopuffer::Models::RerankLimit

  RerankModelParams = Turbopuffer::Models::RerankModelParams

  Row = Turbopuffer::Models::Row

  RrfParams = Turbopuffer::Models::RrfParams

  SaturateParams = Turbopuffer::Models::SaturateParams

  ShardingConfig = Turbopuffer::Models::ShardingConfig

  SparseDistanceMetric = Turbopuffer::Models::SparseDistanceMetric

  Tokenizer = Turbopuffer::Models::Tokenizer

  Vector = Turbopuffer::Models::Vector

  VectorEncoding = Turbopuffer::Models::VectorEncoding

  WriteBilling = Turbopuffer::Models::WriteBilling

  WritePerformance = Turbopuffer::Models::WritePerformance

  WriteResult = Turbopuffer::Models::WriteResult
end
