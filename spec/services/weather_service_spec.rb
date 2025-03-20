require 'rails_helper'

RSpec.describe WeatherService do
  describe ".get_weather" do
    it "returns weather data with necessary attributes" do
      zip_code = "12345"
      weather = WeatherService.get_weather(zip_code)

      expect(weather).to have_key(:temperature)
      expect(weather).to have_key(:high)
      expect(weather).to have_key(:low)
      expect(weather).to have_key(:condition)
    end

    it "caches weather data for a zip code" do
      zip_code = "12345"
      data = WeatherService.get_weather(zip_code)

      expect(Rails.cache.fetch("weather_#{zip_code}")).to eq(data)
    end
  end
end
