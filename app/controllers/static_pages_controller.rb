class StaticPagesController < ApplicationController
  def home
    api_key = Rails.application.credentials.dig(:pexels, :api_key)
    client = PexelsClient.new(api_key)

    @photos = []

    if params[:query].present?
      # Handle Keyword Search
      response = client.search_photos(params[:query])
      if response.status == 200
        @photos = JSON.parse(response.body)["photos"] || []
      end

    elsif params[:collection_id].present?
      # Handle Collection Loading (Your existing code)
      response = client.collection_photos(params[:collection_id])
      if response.status == 200
        @photos = JSON.parse(response.body)["media"] || []
      end
    end
  end
end
