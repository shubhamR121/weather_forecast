require 'rails_helper'

RSpec.describe WeatherController, type: :controller do
  describe "GET #show" do
    it "returns a successful response" do
      get :show, params: { address: "123 Main St" }
      expect(response).to have_http_status(:success)
    end

    it "retrieves weather from cache if available" do
      address = "123 Main St"
      zip_code = address.hash.abs % 100000  # Ensure same zip code logic
      cached_weather = { temperature: 25, high: 30, low: 20, condition: "Sunny" }
      
      Rails.cache.write("weather_#{zip_code}", cached_weather, expires_in: 30.minutes)

      get :show, params: { address: address }

      expect(assigns(:weather)[:from_cache]).to be_truthy
    end
  end
end
