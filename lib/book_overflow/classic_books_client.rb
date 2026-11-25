require "faraday"
require "json"

module BookOverflow
  # GET /ClassicBooks/random: asks ClassicBooks for a book, as JSON. Uses Faraday, with its default Net::HTTP adapter.
  class ClassicBooksClient
    class Error < StandardError; end

    def initialize(base_url)
      @connection = Faraday.new(url: base_url.sub(%r{/+\z}, ""))
    end

    def random_book
      response = @connection.get("/ClassicBooks/random") { |request| request.headers["Accept"] = "application/json" }
      raise Error, "ClassicBooks responded with HTTP #{response.status}" unless response.success?

      JSON.parse(response.body)
    end
  end
end
