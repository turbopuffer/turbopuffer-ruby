# frozen_string_literal: true

module Turbopuffer
  class Client < Turbopuffer::Internal::Transport::BaseClient
    # Default max number of retries to attempt after a failed retryable request.
    DEFAULT_MAX_RETRIES = 4

    # Default per-request timeout.
    DEFAULT_TIMEOUT_IN_SECONDS = 60.0

    # Default initial retry delay in seconds.
    # Overall delay is calculated using exponential backoff + jitter.
    DEFAULT_INITIAL_RETRY_DELAY = 0.25

    # Default max retry delay in seconds.
    DEFAULT_MAX_RETRY_DELAY = 8.0

    # Default max number of concurrent HTTP connections to each origin.
    DEFAULT_MAX_CONNECTIONS = Turbopuffer::Internal::Transport::PooledNetRequester::DEFAULT_MAX_CONNECTIONS

    # API key used for authentication.
    # @return [String]
    attr_reader :api_key

    # The turbopuffer region to use.
    # @return [String, nil]
    attr_reader :region

    # @return [String, nil]
    attr_reader :default_namespace

    # Creates a new namespace resource.
    #
    # @param namespace [String] The ID of the namespace.
    #
    # @return [Turbopuffer::Namespace]
    def namespace(namespace)
      Turbopuffer::Namespace.new(self, namespace)
    end

    # List namespaces. See https://turbopuffer.com/docs/namespaces.
    #
    # @overload namespaces(cursor: nil, page_size: nil, prefix: nil, request_options: {})
    #
    # @param cursor [String] Retrieve the next page of results.
    #
    # @param page_size [Integer] Limit the number of results per page.
    #
    # @param prefix [String] Retrieve only the namespaces that match the prefix.
    #
    # @param request_options [Turbopuffer::RequestOptions, Hash{Symbol=>Object}, nil]
    #
    # @return [Turbopuffer::Internal::NamespacePage<Turbopuffer::Models::NamespaceSummary>]
    #
    # @see Turbopuffer::Models::ClientNamespacesParams
    def namespaces(params = {})
      parsed, options = Turbopuffer::ClientNamespacesParams.dump_request(params)
      query = Turbopuffer::Internal::Util.encode_query_params(parsed)
      request(
        method: :get,
        path: "v1/namespaces",
        query: query,
        page: Turbopuffer::Internal::NamespacePage,
        model: Turbopuffer::NamespaceSummary,
        options: options
      )
    end

    # @api private
    #
    # @return [Hash{String=>String}]
    private def auth_headers
      return {} if @api_key.nil?

      {"authorization" => "Bearer #{@api_key}"}
    end

    # Creates and returns a new client for interacting with the API.
    #
    # @param api_key [String, nil] API key used for authentication. Defaults to `ENV["TURBOPUFFER_API_KEY"]`
    #
    # @param region [String, nil] The turbopuffer region to use. Defaults to `ENV["TURBOPUFFER_REGION"]`
    #
    # @param default_namespace [String, nil]
    #
    # @param base_url [String, nil] Override the default base URL for the API, e.g.,
    # `"https://api.example.com/v2/"`. Defaults to `ENV["TURBOPUFFER_BASE_URL"]`
    #
    # @param compression [Boolean] Whether to request compressed responses. Defaults to false.
    #
    # @param telemetry [Boolean, nil] Whether to report client-side request timings to turbopuffer on
    # subsequent requests. Defaults to `ENV["TURBOPUFFER_TELEMETRY"]`, and is off when that's unset.
    #
    # @param max_retries [Integer] Max number of retries to attempt after a failed retryable request.
    #
    # @param timeout [Float]
    #
    # @param initial_retry_delay [Float]
    #
    # @param max_retry_delay [Float]
    #
    # @param max_connections [Integer] Max number of concurrent HTTP connections to each origin. When all are in use,
    # requests wait for one to become free, with the wait counting towards the request
    # timeout.
    def initialize(
      api_key: ENV["TURBOPUFFER_API_KEY"],
      region: ENV["TURBOPUFFER_REGION"],
      default_namespace: nil,
      base_url: ENV["TURBOPUFFER_BASE_URL"],
      compression: false,
      telemetry: nil,
      max_retries: self.class::DEFAULT_MAX_RETRIES,
      timeout: self.class::DEFAULT_TIMEOUT_IN_SECONDS,
      initial_retry_delay: self.class::DEFAULT_INITIAL_RETRY_DELAY,
      max_retry_delay: self.class::DEFAULT_MAX_RETRY_DELAY,
      max_connections: self.class::DEFAULT_MAX_CONNECTIONS
    )
      base_url ||= "https://{region}.turbopuffer.com"

      if api_key.nil?
        raise ArgumentError.new("api_key is required, and can be set via environ: \"TURBOPUFFER_API_KEY\"")
      end

      headers = compression ? {} : {"accept-encoding" => "identity"}
      custom_headers_env = ENV["TURBOPUFFER_CUSTOM_HEADERS"]
      unless custom_headers_env.nil?
        parsed = {}
        custom_headers_env.split("\n").each do |line|
          colon = line.index(":")
          unless colon.nil?
            parsed[line[0...colon].strip] = line[(colon + 1)..].strip
          end
        end
        headers = parsed.merge(headers)
      end

      if base_url.include?("{region}")
        if region.nil?
          raise ArgumentError.new("region is required when base_url contains {region} placeholder: #{base_url}")
        end
        base_url = base_url.gsub("{region}", region)
      elsif !region.nil?
        raise ArgumentError.new("region is set, but would be ignored (baseUrl does not contain {region} placeholder: #{base_url})")
      end

      @default_namespace = default_namespace&.to_s
      @api_key = api_key.to_s
      @region = region&.to_s

      super(
        base_url: base_url,
        timeout: timeout,
        max_retries: max_retries,
        initial_retry_delay: initial_retry_delay,
        max_retry_delay: max_retry_delay,
        max_connections: max_connections,
        headers: headers
      )

      buffer = Turbopuffer::Internal::Telemetry.buffer_for(telemetry, @api_key, @base_url.to_s)
      self.request_observer = Turbopuffer::Internal::Telemetry::Observer.new(buffer) if buffer
    end
  end
end
