# typed: strong

module Turbopuffer
  AggregationGroup =
    T.let(
      Turbopuffer::Models::AggregationGroup,
      Turbopuffer::Internal::Type::Converter
    )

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

  ContainsAllTokensFilterParams =
    Turbopuffer::Models::ContainsAllTokensFilterParams

  ContainsAnyTokenFilterParams =
    Turbopuffer::Models::ContainsAnyTokenFilterParams

  CopyFromNamespaceOperation = Turbopuffer::Models::CopyFromNamespaceOperation

  CopyFromNamespaceOperationResult =
    Turbopuffer::Models::CopyFromNamespaceOperationResult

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

  NamespaceHintCacheWarmParams =
    Turbopuffer::Models::NamespaceHintCacheWarmParams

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

  NamespaceStartCopyFromParams =
    Turbopuffer::Models::NamespaceStartCopyFromParams

  NamespaceSummary = Turbopuffer::Models::NamespaceSummary

  NamespaceUpdateMetadataParams =
    Turbopuffer::Models::NamespaceUpdateMetadataParams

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
