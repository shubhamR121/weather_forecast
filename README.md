# Weather Forecast App

## Overview
This application accepts an address, generates simulated weather data, and caches it for 30 minutes. 

## Features
- Accepts an address as input
- Generates a pseudo zip code for caching
- Caches forecast data for 30 minutes
- Retrieves data from cache if available
- Displays forecast details including temperature, high, low, and condition

## Setup Instructions
1. Clone the repository
2. Run `bundle install`
3. Start the server with `rails server`
4. Access the weather forecast at `/weather?address=your_address`

## Testing
Run `rspec` to execute unit tests.
