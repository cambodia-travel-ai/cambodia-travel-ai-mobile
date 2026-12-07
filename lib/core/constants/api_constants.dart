class ApiConstants {
  ApiConstants._();

  // Base URL - Use emulator IP for Android emulator, localhost for iOS/web
  static const String baseUrl = 'http://10.0.2.2:8000/api';
  // For physical device, use: 'http://192.168.x.x:8000/api'
  // For iOS simulator/web, use: 'http://127.0.0.1:8000/api'

  // Endpoints
  static const String aiChatEndpoint = '/ai-chat';
  static const String tripPlannerEndpoint = '/trip-planner';
  static const String savedTripsEndpoint = '/saved-trips';
  static const String destinationsEndpoint = '/destinations';
  static const String nearbyPlacesEndpoint = '/nearby-places';
  static const String hotelsEndpoint = '/hotels';
  static const String restaurantsEndpoint = '/restaurants';
  static const String authEndpoint = '/auth';
  
  static const Duration requestTimeout = Duration(seconds: 30);
  
  // Full URLs
  static String get aiChatUrl => '$baseUrl$aiChatEndpoint';
  static String get tripPlannerUrl => '$baseUrl$tripPlannerEndpoint';
  static String get savedTripsUrl => '$baseUrl$savedTripsEndpoint';
  static String get destinationsUrl => '$baseUrl$destinationsEndpoint';
  static String get nearbyPlacesUrl => '$baseUrl$nearbyPlacesEndpoint';
  static String get hotelsUrl => '$baseUrl$hotelsEndpoint';
  static String get restaurantsUrl => '$baseUrl$restaurantsEndpoint';
  static String get authUrl => '$baseUrl$authEndpoint';
}
