class PexelsClient
  def initialize(api_key)
    @api_key = api_key
    @conn = Faraday.new(url: "https://api.pexels.com/")
  end

  def collection_photos(collection_id, per_page = 15)
    # Pexels path syntax requires v1/collections/
    @conn.get("v1/collections/#{collection_id}") do |request|
      # IMPORTANT: Ensure absolutely no whitespace or "Bearer " text is attached
      request.headers["Authorization"] = @api_key.to_s.strip
      request.headers["User-Agent"]    = "RubyRailsPexelsClient/1.0"
      request.params["per_page"]       = per_page
    end
  end

  def search_photos(query, per_page = 15)
    @conn.get("v1/search") do |request|
      request.headers["Authorization"] = @api_key.to_s.strip
      request.headers["User-Agent"]    = "RubyRailsPexelsClient/1.0"
      request.params["query"]          = query
      request.params["per_page"]       = per_page
    end
  end
end
