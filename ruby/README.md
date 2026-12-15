# IP Demographics API - Ruby Gem

IP Demographics combines IP geolocation with Census demographic data to provide demographic information for any IP address. Get location, income, education, and housing data based on the IP's geographic location. Demographics cover US ZIP codes; other locations return the location with demographics set to null. Paid plans can also pass details=true for an extended profile: commute times and modes, broadband, health insurance, poverty, languages spoken, veterans, age bands and housing age.

## Installation

Add this line to your application's Gemfile:

```ruby
gem 'apiverve_ipdemographics'
```

And then execute:

```bash
$ bundle install
```

Or install it yourself as:

```bash
$ gem install apiverve_ipdemographics
```

## Getting Started

Get your API key at [APIVerve](https://apiverve.com)

### Basic Usage

```ruby
require 'apiverve_ipdemographics'

# Initialize the client
client = APIVerve::Ipdemographics::Client.new(api_key: "YOUR_API_KEY")

# Make a request
response = client.execute({
  ip: "173.172.81.20",
  details: true
})

# Print the response
puts response
```


### Error Handling

```ruby
begin
  response = client.execute({ ip: "173.172.81.20", details: true })
  puts response["data"]
rescue APIVerve::Ipdemographics::ValidationError => e
  puts "Validation error: #{e.errors.join(', ')}"
rescue APIVerve::Ipdemographics::APIError => e
  puts "API error: #{e.message}"
  puts "Status code: #{e.status_code}"
end
```

### Debug Mode

```ruby
# Enable debug logging
client = APIVerve::Ipdemographics::Client.new(
  api_key: "YOUR_API_KEY",
  debug: true
)
```

## Example Response

```json
{
  "status": "ok",
  "error": null,
  "data": {
    "ip": "173.172.81.20",
    "location": {
      "zip": "68512",
      "city": "Lincoln",
      "state": "Nebraska",
      "stateCode": "NE",
      "country": "United States",
      "countryCode": "US",
      "latitude": 40.7579,
      "longitude": -96.6962,
      "timezone": "America/Chicago"
    },
    "demographics": {
      "population": 13802,
      "medianAge": 38.8,
      "medianHouseholdIncome": 104448,
      "perCapitaIncome": 57038,
      "medianHomeValue": 322400,
      "collegeEducatedPct": 51.1,
      "unemploymentRate": 3,
      "homeOwnershipRate": 65.6
    },
    "acsYear": 2024,
    "formatted": {
      "medianHouseholdIncome": "$104,448",
      "perCapitaIncome": "$57,038",
      "medianHomeValue": "$322,400"
    },
    "details": {
      "households": 5841,
      "age": {
        "under18Pct": 21.3,
        "over65Pct": 18.8
      },
      "commute": {
        "meanMinutes": 20.3,
        "driveAlonePct": 74.4,
        "publicTransitPct": 0.1,
        "walkedPct": 0.3,
        "workFromHomePct": 13.9
      },
      "broadbandPct": 96.3,
      "healthInsuredPct": 95.7,
      "povertyRate": 6.6,
      "otherLanguagePct": 12.1,
      "veteranPct": 6,
      "giniIndex": 0.4227,
      "medianYearBuilt": 2000,
      "rentBurdenPct": 23.8
    }
  }
}
```

## Documentation

For more information, visit the [API Documentation](https://docs.apiverve.com/ref/ipdemographics?utm_source=rubygems&utm_medium=referral&utm_content=readme).

## Support

- Website: [https://apiverve.com/marketplace/ipdemographics?utm_source=ruby&utm_medium=referral&utm_content=readme](https://apiverve.com/marketplace/ipdemographics?utm_source=ruby&utm_medium=referral&utm_content=readme)
- Email: hello@apiverve.com

## License

This gem is available under the [MIT License](LICENSE).
