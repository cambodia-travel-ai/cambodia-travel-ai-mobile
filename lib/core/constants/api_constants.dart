/// Configurable API endpoints for the hosted Laravel Sanctum REST API backend.
/// Paths are relative to AppConstants.baseUrl
/// (default: https://cambodia-travel-ai-api.onrender.com/api).
class ApiConstants {
  ApiConstants._();

  /// Set to true via --dart-define=USE_MOCK_AUTH=true for offline UI testing.
  static const bool useMockAuth = bool.fromEnvironment(
    'USE_MOCK_AUTH',
    defaultValue: false,
  );

  // Verified Authentication & User endpoints
  static const String registerEndpoint = String.fromEnvironment(
    'AUTH_REGISTER_ENDPOINT',
    defaultValue: '/register',
  );
  static const String loginEndpoint = String.fromEnvironment(
    'AUTH_LOGIN_ENDPOINT',
    defaultValue: '/login',
  );
  static const String logoutEndpoint = String.fromEnvironment(
    'AUTH_LOGOUT_ENDPOINT',
    defaultValue: '/logout',
  );
  static const String forgotPasswordEndpoint = String.fromEnvironment(
    'AUTH_FORGOT_PASSWORD_ENDPOINT',
    defaultValue: '/forgot-password',
  );
  static const String currentUserEndpoint = String.fromEnvironment(
    'AUTH_USER_ENDPOINT',
    defaultValue: '/user',
  );
  static const String updateProfileEndpoint = String.fromEnvironment(
    'AUTH_UPDATE_PROFILE_ENDPOINT',
    defaultValue: '/user/profile',
  );

  // Team feature endpoints
  static const String aiChatEndpoint = '/ai-chat';
  static const String tripsEndpoint = '/trips';
  static const String destinationsEndpoint = '/destinations';
  static const String hotelsEndpoint = '/hotels';
  static const String restaurantsEndpoint = '/restaurants';

  /// Render free-tier instances can take 30-50s on cold start.
  static const Duration connectTimeout = Duration(seconds: 60);
  static const Duration receiveTimeout = Duration(seconds: 60);
  static const Duration sendTimeout = Duration(seconds: 30);
}
