class ApiConstants {
  ApiConstants._();

  static const String aiChatEndpoint = '/api/ai-chat';
  static const String tripsEndpoint = '/api/trips';
  static const String destinationsEndpoint = '/api/destinations';
  static const String hotelsEndpoint = '/api/hotels';
  static const String restaurantsEndpoint = '/api/restaurants';
  static const Duration requestTimeout = Duration(seconds: 30);
}
