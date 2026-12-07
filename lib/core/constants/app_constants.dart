class AppConstants {
  AppConstants._();

  static const String appName = 'Cambodia Travel AI';
  static const String appVersion = '1.0.0';
  static const String baseUrl = 'http://10.0.2.2:8000/api';
  static const Duration defaultDuration = Duration(milliseconds: 300);
  static const double defaultPadding = 16.0;
  static const double smallPadding = 8.0;
  static const double largePadding = 24.0;
  static const double defaultBorderRadius = 16.0;
  static const double cardBorderRadius = 20.0;
  
  // Google Maps
  static const String googleMapsApiKey = 'YOUR_GOOGLE_MAPS_API_KEY';
  
  // Default location (Phnom Penh, Cambodia)
  static const double defaultLatitude = 11.5564;
  static const double defaultLongitude = 104.9282;
  
  // Animation durations
  static const Duration shortAnimation = Duration(milliseconds: 200);
  static const Duration mediumAnimation = Duration(milliseconds: 300);
  static const Duration longAnimation = Duration(milliseconds: 500);
}
