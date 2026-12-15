# IP Demographics API - PHP Package

IP Demographics combines IP geolocation with Census demographic data to provide demographic information for any IP address. Get location, income, education, and housing data based on the IP's geographic location. Demographics cover US ZIP codes; other locations return the location with demographics set to null. Paid plans can also pass details=true for an extended profile: commute times and modes, broadband, health insurance, poverty, languages spoken, veterans, age bands and housing age.

## Installation

Install via Composer:

```bash
composer require apiverve/ipdemographics
```

## Getting Started

Get your API key at [APIVerve](https://apiverve.com)

### Basic Usage

```php
<?php

require_once 'vendor/autoload.php';

use APIVerve\Ipdemographics\Client;

// Initialize the client
$client = new Client('YOUR_API_KEY');

// Make a request
$response = $client->execute([
    'ip' => '173.172.81.20',
    'details' => true
]);

// Print the response
print_r($response);
```


### Error Handling

```php
use APIVerve\Ipdemographics\Client;
use APIVerve\Ipdemographics\Exceptions\APIException;
use APIVerve\Ipdemographics\Exceptions\ValidationException;

try {
    $response = $client->execute(['ip' => '173.172.81.20', 'details' => true]);
    print_r($response['data']);
} catch (ValidationException $e) {
    echo "Validation error: " . implode(', ', $e->getErrors());
} catch (APIException $e) {
    echo "API error: " . $e->getMessage();
    echo "Status code: " . $e->getStatusCode();
}
```

### Debug Mode

```php
// Enable debug logging
$client = new Client(
    apiKey: 'YOUR_API_KEY',
    debug: true
);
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

## Requirements

- PHP 7.4 or higher
- Guzzle HTTP client

## Documentation

For more information, visit the [API Documentation](https://docs.apiverve.com/ref/ipdemographics?utm_source=packagist&utm_medium=referral&utm_content=readme).

## Support

- Website: [https://apiverve.com/marketplace/ipdemographics?utm_source=php&utm_medium=referral&utm_content=readme](https://apiverve.com/marketplace/ipdemographics?utm_source=php&utm_medium=referral&utm_content=readme)
- Email: hello@apiverve.com

## License

This package is available under the [MIT License](LICENSE).
