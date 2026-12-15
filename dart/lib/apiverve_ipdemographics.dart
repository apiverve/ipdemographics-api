/// IP Demographics API client for Dart/Flutter
///
/// IP Demographics combines IP geolocation with Census demographic data to provide demographic information for any IP address. Get location, income, education, and housing data based on the IP's geographic location. Demographics cover US ZIP codes; other locations return the location with demographics set to null. Paid plans can also pass details=true for an extended profile: commute times and modes, broadband, health insurance, poverty, languages spoken, veterans, age bands and housing age.
///
/// For more information, visit: https://apiverve.com/marketplace/ipdemographics?utm_source=dart&utm_medium=referral&utm_content=readme
library apiverve_ipdemographics;

export 'src/client.dart';
export 'src/models.dart';
