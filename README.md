# [IP Demographics API](https://apiverve.com/marketplace/ipdemographics?utm_source&#x3D;github&amp;utm_medium&#x3D;referral&amp;utm_content&#x3D;readme)

IP Demographics combines IP geolocation with Census demographic data to provide demographic information for any IP address. Get location, income, education, and housing data based on the IP&#x27;s geographic location. Demographics cover US ZIP codes; other locations return the location with demographics set to null. Paid plans can also pass details&#x3D;true for an extended profile: commute times and modes, broadband, health insurance, poverty, languages spoken, veterans, age bands and housing age.

The IP Demographics API provides a simple, reliable way to integrate ip demographics functionality into your applications. Built for developers who need production-ready ip demographics capabilities without the complexity of building from scratch.

**[View API Details →](https://apiverve.com/marketplace/ipdemographics?utm_source&#x3D;github&amp;utm_medium&#x3D;referral&amp;utm_content&#x3D;readme)**

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![API Status](https://img.shields.io/badge/Status-Active-green.svg)](https://apiverve.com/marketplace/ipdemographics?utm_source&#x3D;github&amp;utm_medium&#x3D;referral&amp;utm_content&#x3D;readme)
[![Method](https://img.shields.io/badge/Method-GET-blue.svg)](#)
[![Platform](https://img.shields.io/badge/Platform-Multi--Platform-orange.svg)](#installation)

**Available on:**
[![npm](https://img.shields.io/badge/npm-CB3837?style=flat&logo=npm&logoColor=white)](https://www.npmjs.com/package/@apiverve/ipdemographics)
[![NuGet](https://img.shields.io/badge/NuGet-004880?style=flat&logo=nuget&logoColor=white)](https://www.nuget.org/packages/APIVerve.API.IPDemographics)
[![PyPI](https://img.shields.io/badge/PyPI-3776AB?style=flat&logo=python&logoColor=white)](https://pypi.org/project/apiverve-ipdemographics/)
[![RubyGems](https://img.shields.io/badge/RubyGems-E9573F?style=flat&logo=rubygems&logoColor=white)](https://rubygems.org/gems/apiverve_ipdemographics)
[![Packagist](https://img.shields.io/badge/Packagist-F28D1A?style=flat&logo=packagist&logoColor=white)](https://packagist.org/packages/apiverve/ipdemographics)
[![Go](https://img.shields.io/badge/Go-00ADD8?style=flat&logo=go&logoColor=white)](#-go)
[![Dart](https://img.shields.io/badge/Dart-0175C2?style=flat&logo=dart&logoColor=white)](https://pub.dev/packages/apiverve_ipdemographics)
[![JitPack](https://img.shields.io/badge/JitPack-2E7D32?style=flat&logo=android&logoColor=white)](#-android-jitpack)

---

## Quick Start

### Using JavaScript

```javascript
async function callIPDemographicsAPI() {
    try {
        const params = new URLSearchParams({
            ip: '173.172.81.20'
        });

        const response = await fetch(`https://api.apiverve.com/v1/ipdemographics?${params}`, {
            method: 'GET',
            headers: {
                'x-api-key': 'YOUR_API_KEY_HERE'
            }
        });

        const data = await response.json();
        console.log(data);
    } catch (error) {
        console.error('Error:', error);
    }
}

callIPDemographicsAPI();
```

### Using cURL

```bash
curl -X GET "https://api.apiverve.com/v1/ipdemographics?ip=173.172.81.20" \
  -H "x-api-key: YOUR_API_KEY_HERE"
```

**Get your API key:** [https://apiverve.com](https://apiverve.com)

**📁 For more examples, see the [examples folder](./examples/)**

---

## Installation

Choose your preferred programming language:

### 📦 NPM (JavaScript/Node.js)

```bash
npm install @apiverve/ipdemographics
```

[**View NPM Package →**](https://www.npmjs.com/package/@apiverve/ipdemographics) | [**Package Code →**](./npm/)

---

### 🔷 NuGet (.NET/C#)

```bash
dotnet add package APIVerve.API.IPDemographics
```

[**View NuGet Package →**](https://www.nuget.org/packages/APIVerve.API.IPDemographics) | [**Package Code →**](./nuget/)

---

### 🐍 Python (PyPI)

```bash
pip install apiverve-ipdemographics
```

[**View PyPI Package →**](https://pypi.org/project/apiverve-ipdemographics/) | [**Package Code →**](./python/)

---

### 💎 Ruby (RubyGems)

```bash
gem install apiverve_ipdemographics
```

[**View RubyGems Package →**](https://rubygems.org/gems/apiverve_ipdemographics) | [**Package Code →**](./ruby/)

---

### 🐘 PHP (Packagist)

```bash
composer require apiverve/ipdemographics
```

[**View Packagist Package →**](https://packagist.org/packages/apiverve/ipdemographics) | [**Package Code →**](./php/)

---

### 🎯 Dart (pub.dev)

```bash
dart pub add apiverve_ipdemographics
```

[**View pub.dev Package →**](https://pub.dev/packages/apiverve_ipdemographics) | [**Package Code →**](./dart/)

---

### 🤖 Android (JitPack)

```gradle
implementation 'com.github.apiverve:ipdemographics-api:1.0.0'
```

[**Package Code →**](./android/)

---

### 🐹 Go

```bash
go get github.com/apiverve/ipdemographics-api/go
```

[**Package Code →**](./go/)

---

## Why Use This API?

| Feature | Benefit |
|---------|---------|
| **Multi-language SDKs** | Native packages for JavaScript, Python, C#, Go, and Android |
| **Simple Integration** | Single API key authentication, consistent response format |
| **Production Ready** | 99.9% uptime SLA, served from 24 global regions |
| **Comprehensive Docs** | Full examples, OpenAPI spec, and dedicated support |

---

## Documentation

- 🏠 **API Home:** [IP Demographics API](https://apiverve.com/marketplace/ipdemographics?utm_source&#x3D;github&amp;utm_medium&#x3D;referral&amp;utm_content&#x3D;readme)
- 📚 **API Reference:** [docs.apiverve.com/ref/ipdemographics](https://docs.apiverve.com/ref/ipdemographics)
- 📖 **OpenAPI Spec:** [openapi.yaml](./openapi.yaml)
- 💡 **Examples:** [examples/](./examples/)

---

## What Can You Build?

The IP Demographics API is commonly used for:

- **Web Applications** - Add ip demographics features to your frontend or backend
- **Mobile Apps** - Native SDKs for Android development
- **Automation** - Integrate with n8n, Zapier, or custom workflows
- **SaaS Products** - Enhance your product with ip demographics capabilities
- **Data Pipelines** - Process and analyze data at scale

---

## API Reference

### Authentication
All requests require an API key in the header:
```
x-api-key: YOUR_API_KEY_HERE
```

Get your API key: [https://apiverve.com](https://apiverve.com)

### Response Format

Every APIVerve endpoint returns the same envelope — check `status`, then read `data`:

```json
{
  "status": "ok",
  "error": null,
  "data": { ... }
}
```

### Example Response

A real response from the IP Demographics API:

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

## Support & Community

- 🏠 **API Home**: [IP Demographics API](https://apiverve.com/marketplace/ipdemographics?utm_source&#x3D;github&amp;utm_medium&#x3D;referral&amp;utm_content&#x3D;readme)
- 💬 **Support**: [https://apiverve.com/contact](https://apiverve.com/contact)
- 🐛 **Issues**: [GitHub Issues](../../issues)
- 📖 **Documentation**: [https://docs.apiverve.com](https://docs.apiverve.com)
- 🌐 **Website**: [https://apiverve.com](https://apiverve.com)

---

## Contributing

We welcome contributions! Please see [CONTRIBUTING.md](CONTRIBUTING.md) for guidelines.

---

## Security

For security concerns, please review our [Security Policy](SECURITY.md).

---

## License

This project is licensed under the **MIT License** - see the [LICENSE](LICENSE) file for details.

---

## Acknowledgments

Built with ❤️ by [APIVerve](https://apiverve.com)

Copyright © 2026 APIVerve. All rights reserved.
