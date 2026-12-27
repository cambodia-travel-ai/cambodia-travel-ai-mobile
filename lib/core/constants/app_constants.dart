class AppConstants {
  AppConstants._();

  static const String appName = 'Cambodia Travel AI';
  static const String appVersion = '1.0.0';

  /// Configurable Laravel API Base URL (hosted on Render).
  /// Override at build/run time with:
  /// --dart-define=API_BASE_URL=https://your-laravel-backend.com/api
  static const String baseUrl = String.fromEnvironment(
    'API_BASE_URL',
    defaultValue: 'https://cambodia-travel-ai-api.onrender.com/api',
  );

  static const Duration defaultDuration = Duration(milliseconds: 300);
  static const double defaultPadding = 16.0;
  static const double defaultBorderRadius = 12.0;
}
