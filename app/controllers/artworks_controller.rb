class ArtworksController < ApplicationController
  def display
    require 'net/http'
    require 'json'
    url = 'https://collectionapi.metmuseum.org/public/collection/v1/objects/437133' 
    uri = URI(url)
    response = Net::HTTP.get(uri)
    data = JSON.parse(response)
    info = "#{data['department']}\n
    Title:#{data['title']}\n
    Artist:#{data['artistDisplayName']}\n
    Dated:#{data['objectDate']}\n
    Medium:#{data['medium']}\n
    Artist Background:#{data['artistDisplayBio']}\n
    Art Background:#{data['creditLine']}"

    render json: info
    #Tip: Don't typically want to use the info defined above. better to send all the data through the server.
  end
end
