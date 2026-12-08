class ApiConfig {
  ApiConfig._();

  /// Base URL for the API, configurable via [String.fromEnvironment] with key [ApiConfig.apiBaseUrlEnvironmentKey].
  /// The default value matches the production backend URL configured in [AppConstants].
  static String get baseUrl => String.fromEnvironment(
    apiBaseUrlEnvironmentKey,
    defaultValue: 'https://cambodia-travel-ai-api.onrender.com',
  ).trim();

  /// Environment variable key used to override the base URL.
  /// Configure via: `flutter run --dart-define=API_BASE_URL=<url>`
  static const String apiBaseUrlEnvironmentKey = 'API_BASE_URL';

  /// Endpoint path for destinations resource.
  /// Use with [buildUrl] to construct the full API endpoint.
  static const String destinations = 'destinations';

  /// Endpoint path for provinces resource.
  /// Use with [buildUrl] to construct the full API endpoint.
  static const String provinces = 'provinces';

  /// Endpoint path for categories resource.
  /// Use with [buildUrl] to construct the full API endpoint.
  static const String categories = 'categories';

  /// Endpoint path for favorites resource.
  /// Use with [buildUrl] to construct the full API endpoint.
  static const String favorites = 'favorites';

  /// Endpoint path for reviews resource.
  /// Use with [buildUrl] to construct the full API endpoint.
  static const String reviews = 'reviews';

  /// Build a full API URL from an [endpoint] path.
  ///
  /// The method ensures no duplicate [/api/] segments appear in the resulting URL
  /// by normalizing the base URL and endpoint path.
  static String buildUrl(String endpoint) {
    final base = baseUrl.endsWith('/')
        ? baseUrl.substring(0, baseUrl.length - 1)
        : baseUrl;
    final end = endpoint.startsWith('/') ? endpoint.substring(1) : endpoint;

    // Normalize base to ensure it has /api/ prefix if not present
    final normalizedBase = base.endsWith('/api') ? base : '$base/api';

    return '$normalizedBase/$end';
  }
}
