class WeatherController < ApplicationController
  def show
    address = params[:address]
    zip_code = generate_pseudo_zip_code(address)
    
    weather_data = WeatherService.get_weather(zip_code)
    from_cache = Rails.cache.exist?("weather_#{zip_code}")
    
    @weather = weather_data.merge(from_cache: from_cache)
  end
end
