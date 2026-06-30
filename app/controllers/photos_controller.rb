class PhotosController < ApplicationController
  def index
    client = PexelsClient.new
    @photos_data = client.search_photos("cool stuff")
  end
end
