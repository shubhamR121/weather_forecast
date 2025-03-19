class WeatherService
  def self.get_weather(zip_code)
    Rails.cache = ActiveSupport::Cache::MemoryStore.new
    Rails.cache.fetch("weather_#{zip_code}", expires_in: 30.minutes) do
      generate_weather_data
    end
  end

  private

  def self.generate_weather_data
    {
      temperature: rand(-10..40),
      high: rand(10..50),
      low: rand(-20..10),
      condition: ["Sunny", "Cloudy", "Rainy", "Snowy"].sample
    }
  end
end
