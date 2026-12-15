IP Demographics API
============

IP Demographics combines IP geolocation with Census demographic data to provide demographic information for any IP address. Get location, income, education, and housing data based on the IP's geographic location. Demographics cover US ZIP codes; other locations return the location with demographics set to null. Paid plans can also pass details=true for an extended profile: commute times and modes, broadband, health insurance, poverty, languages spoken, veterans, age bands and housing age.


[![PyPI version](https://img.shields.io/pypi/v/apiverve-ipdemographics.svg)](https://pypi.org/project/apiverve-ipdemographics/)

This is a Python wrapper for the [IP Demographics API](https://apiverve.com/marketplace/ipdemographics?utm_source=pypi&utm_medium=referral&utm_content=readme)

---

## Installation

Using `pip`:

```bash
pip install apiverve-ipdemographics
```

Using `pip3`:

```bash
pip3 install apiverve-ipdemographics
```

---

## Configuration

Before using the IP Demographics API client, you have to setup your account and obtain your API Key.
You can get it by signing up at [https://apiverve.com](https://apiverve.com?utm_source=pypi&utm_medium=referral&utm_content=readme)

---

## Quick Start

Here's a simple example to get you started quickly:

```python
from apiverve_ipdemographics.apiClient import IpdemographicsAPIClient

# Initialize the client with your APIVerve API key
api = IpdemographicsAPIClient("[YOUR_API_KEY]")

query = {
    "ip": "173.172.81.20",
    "details": true
}

try:
    # Make the API call
    result = api.execute(query)

    # Print the result
    print(result)
except Exception as e:
    print(f"Error: {e}")
```

---

## Usage

The IP Demographics API documentation is found here: [https://docs.apiverve.com/ref/ipdemographics](https://docs.apiverve.com/ref/ipdemographics?utm_source=pypi&utm_medium=referral&utm_content=readme).
You can find parameters, example responses, and status codes documented here.

### Setup

```python
# Import the client module
from apiverve_ipdemographics.apiClient import IpdemographicsAPIClient

# Initialize the client with your APIVerve API key
api = IpdemographicsAPIClient("[YOUR_API_KEY]")
```

---

## Perform Request

Using the API client, you can perform requests to the API.

###### Define Query

```python
query = {
    "ip": "173.172.81.20",
    "details": true
}
```

###### Simple Request

```python
# Make a request to the API
result = api.execute(query)

# Print the result
print(result)
```

###### Example Response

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

---

## Error Handling

The API client provides comprehensive error handling through the `IpdemographicsAPIClientError` exception. Here are some examples:

### Basic Error Handling

```python
from apiverve_ipdemographics.apiClient import IpdemographicsAPIClient, IpdemographicsAPIClientError

api = IpdemographicsAPIClient("[YOUR_API_KEY]")

query = {
    "ip": "173.172.81.20",
    "details": true
}

try:
    result = api.execute(query)
    print("Success!")
    print(result)
except IpdemographicsAPIClientError as e:
    print(f"API Error: {e.message}")
    if e.status_code:
        print(f"Status Code: {e.status_code}")
    if e.response:
        print(f"Response: {e.response}")
```

### Handling Specific Error Types

```python
from apiverve_ipdemographics.apiClient import IpdemographicsAPIClient, IpdemographicsAPIClientError

api = IpdemographicsAPIClient("[YOUR_API_KEY]")

query = {
    "ip": "173.172.81.20",
    "details": true
}

try:
    result = api.execute(query)

    # Check for successful response
    if result.get('status') == 'success':
        print("Request successful!")
        print(result.get('data'))
    else:
        print(f"API returned an error: {result.get('error')}")

except IpdemographicsAPIClientError as e:
    # Handle API client errors
    if e.status_code == 401:
        print("Unauthorized: Invalid API key")
    elif e.status_code == 429:
        print("Rate limit exceeded")
    elif e.status_code >= 500:
        print("Server error - please try again later")
    else:
        print(f"API error: {e.message}")
except Exception as e:
    # Handle unexpected errors
    print(f"Unexpected error: {str(e)}")
```

### Using Context Manager (Recommended)

The client supports the context manager protocol for automatic resource cleanup:

```python
from apiverve_ipdemographics.apiClient import IpdemographicsAPIClient, IpdemographicsAPIClientError

query = {
    "ip": "173.172.81.20",
    "details": true
}

# Using context manager ensures proper cleanup
with IpdemographicsAPIClient("[YOUR_API_KEY]") as api:
    try:
        result = api.execute(query)
        print(result)
    except IpdemographicsAPIClientError as e:
        print(f"Error: {e.message}")
# Session is automatically closed here
```

---

## Advanced Features

### Debug Mode

Enable debug logging to see detailed request and response information:

```python
from apiverve_ipdemographics.apiClient import IpdemographicsAPIClient

# Enable debug mode
api = IpdemographicsAPIClient("[YOUR_API_KEY]", debug=True)

query = {
    "ip": "173.172.81.20",
    "details": true
}

# Debug information will be printed to console
result = api.execute(query)
```

### Manual Session Management

If you need to manually manage the session lifecycle:

```python
from apiverve_ipdemographics.apiClient import IpdemographicsAPIClient

api = IpdemographicsAPIClient("[YOUR_API_KEY]")

query = {
    "ip": "173.172.81.20",
    "details": true
}

try:
    result = api.execute(query)
    print(result)
finally:
    # Manually close the session when done
    api.close()
```

---

## Customer Support

Need any assistance? [Get in touch with Customer Support](https://apiverve.com/contact?utm_source=pypi&utm_medium=referral&utm_content=readme).

---

## Updates
Stay up to date by following [@apiverveHQ](https://twitter.com/apiverveHQ) on Twitter.

---

## Legal

All usage of the APIVerve website, API, and services is subject to the [APIVerve Terms of Service](https://apiverve.com/terms?utm_source=pypi&utm_medium=referral&utm_content=readme) and all legal documents and agreements.

---

## License
Licensed under the MIT License (MIT)

Copyright (&copy;) 2026 APIVerve, and EvlarSoft LLC

Permission is hereby granted, free of charge, to any person obtaining a copy of this software and associated documentation files (the "Software"), to deal in the Software without restriction, including without limitation the rights to use, copy, modify, merge, publish, distribute, sublicense, and/or sell copies of the Software, and to permit persons to whom the Software is furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE SOFTWARE.
