# IP Demographics API

IP Demographics combines IP geolocation with Census demographic data to provide demographic information for any IP address. Get location, income, education, and housing data based on the IP's geographic location. Demographics cover US ZIP codes; other locations return the location with demographics set to null. Paid plans can also pass details=true for an extended profile: commute times and modes, broadband, health insurance, poverty, languages spoken, veterans, age bands and housing age.

[![npm version](https://img.shields.io/npm/v/@apiverve/ipdemographics.svg)](https://www.npmjs.com/package/@apiverve/ipdemographics)

This is a JavaScript wrapper for the [IP Demographics API](https://apiverve.com/marketplace/ipdemographics?utm_source=npm&utm_medium=referral&utm_content=readme)

---

## Installation

Using npm:
```shell
npm install @apiverve/ipdemographics
```

Using yarn:
```shell
yarn add @apiverve/ipdemographics
```

---

## Configuration

Before using the IP Demographics API client, you have to setup your account and obtain your API Key.
You can get it by signing up at [https://apiverve.com](https://apiverve.com?utm_source=npm&utm_medium=referral&utm_content=readme)

---

## Quick Start

[Get started with the Quick Start Guide](https://docs.apiverve.com/quickstart?utm_source=npm&utm_medium=referral&utm_content=readme)

The IP Demographics API documentation is found here: [https://docs.apiverve.com/ref/ipdemographics](https://docs.apiverve.com/ref/ipdemographics?utm_source=npm&utm_medium=referral&utm_content=readme).
You can find parameters, example responses, and status codes documented here.

### Setup

```javascript
const ipdemographicsAPI = require('@apiverve/ipdemographics');
const api = new ipdemographicsAPI({
    api_key: '[YOUR_API_KEY]'
});
```

---

## Usage

---

### Perform Request

Using the API is simple. All you have to do is make a request. The API will return a response with the data you requested.

```javascript
var query = {
  ip: "173.172.81.20",
  details: false
};

api.execute(query, function (error, data) {
    if (error) {
        return console.error(error);
    } else {
        console.log(data);
    }
});
```

---

### Using Promises

You can also use promises to make requests. The API returns a promise that you can use to handle the response.

```javascript
var query = {
  ip: "173.172.81.20",
  details: false
};

api.execute(query)
    .then(data => {
        console.log(data);
    })
    .catch(error => {
        console.error(error);
    });
```

---

### Using Async/Await

You can also use async/await to make requests. The API returns a promise that you can use to handle the response.

```javascript
async function makeRequest() {
    var query = {
  ip: "173.172.81.20",
  details: false
};

    try {
        const data = await api.execute(query);
        console.log(data);
    } catch (error) {
        console.error(error);
    }
}
```

---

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

---

## Customer Support

Need any assistance? [Get in touch with Customer Support](https://apiverve.com/contact?utm_source=npm&utm_medium=referral&utm_content=readme).

---

## Updates

Stay up to date by following [@apiverveHQ](https://twitter.com/apiverveHQ) on Twitter.

---

## Legal

All usage of the APIVerve website, API, and services is subject to the [APIVerve Terms of Service](https://apiverve.com/terms?utm_source=npm&utm_medium=referral&utm_content=readme) and [Privacy Policy](https://apiverve.com/privacy?utm_source=npm&utm_medium=referral&utm_content=readme).

---

## License
Licensed under the MIT License (MIT)

Copyright (&copy;) 2026 APIVerve, and EvlarSoft LLC

Permission is hereby granted, free of charge, to any person obtaining a copy of this software and associated documentation files (the "Software"), to deal in the Software without restriction, including without limitation the rights to use, copy, modify, merge, publish, distribute, sublicense, and/or sell copies of the Software, and to permit persons to whom the Software is furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE SOFTWARE.
