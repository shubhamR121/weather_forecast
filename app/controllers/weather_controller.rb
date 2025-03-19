class WeatherController < ApplicationController
  def show
    address = params[:address]
    zip_code = generate_pseudo_zip_code(address)
    
    weather_data = Rails.cache.fetch("weather_#{zip_code}", expires_in: 30.minutes) do
      generate_weather_data
    end
    
    @weather = weather_data.merge(from_cache: Rails.cache.exist?("weather_#{zip_code}"))
  end

  private

  def generate_pseudo_zip_code(address)
    address.hash % 100000
  end

  def generate_weather_data
    {
      temperature: rand(-10..40),
      high: rand(10..50),
      low: rand(-20..10),
      condition: ["Sunny", "Cloudy", "Rainy", "Snowy"].sample
    }
  end
end
