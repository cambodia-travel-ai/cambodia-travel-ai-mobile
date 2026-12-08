/// Error thrown by [ApiClient] for both HTTP status errors and transport errors.
///
/// HTTP status errors (non-2xx responses) carry a non-null [statusCode] and the
/// decoded response [data] (e.g. Laravel validation errors for HTTP 422).
///
/// Transport errors (for example a socket failure where no HTTP response was
/// received) carry a `null` [statusCode] and can be detected via
/// [isNetworkError].
class ApiException implements Exception {
  const ApiException({required this.message, this.statusCode, this.data});

  /// Human-readable error message.
  final String message;

  /// HTTP status code for server-side errors.
  ///
  /// `null` when the failure happened before an HTTP response was received
  /// (i.e. a transport/network error).
  final int? statusCode;

  /// Decoded response payload (e.g. Laravel `errors` map) or the raw body
  /// string when the response was not valid JSON.
  final dynamic data;

  /// Whether this error represents a transport failure rather than an HTTP
  /// status error.
  bool get isNetworkError => statusCode == null;

  @override
  String toString() => 'ApiException(${statusCode ?? 'network'}): $message';
}
