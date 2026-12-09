/// Base type for every error thrown by the network layer.
///
/// Catching [AppException] lets callers handle all API/network failures in one
/// place, while the concrete subtypes allow for precise handling.
class AppException implements Exception {
  const AppException({required this.message, this.statusCode, this.data});

  /// Human-readable, safe-to-display error message.
  final String message;

  /// HTTP status code for server-side errors, or `null` when no HTTP response
  /// was received (transport/timeout errors).
  final int? statusCode;

  /// Decoded response payload (for example Laravel `errors`), the raw body
  /// string for non-JSON responses, or `null` when there was no body.
  final dynamic data;

  @override
  String toString() =>
      '$runtimeType(statusCode: ${statusCode ?? 'none'}): $message';
}

/// An HTTP error response (a mapped non-2xx status).
///
/// HTTP 400 and any status without a more specific subtype use this directly.
class ApiException extends AppException {
  const ApiException({required super.message, super.statusCode, super.data});
}

/// A transport failure where no HTTP response was received.
class NetworkException extends AppException {
  const NetworkException({
    super.message =
        'A network error occurred. Please check your connection and try again.',
  });
}

/// The request did not complete within the configured timeout.
class ApiTimeoutException extends NetworkException {
  const ApiTimeoutException({
    super.message = 'The request timed out. Please try again.',
  });
}

/// HTTP 401 Unauthorized.
class UnauthorizedException extends ApiException {
  const UnauthorizedException({
    super.message = 'Unauthorized. Please log in again.',
    super.statusCode = 401,
    super.data,
  });
}

/// HTTP 403 Forbidden.
class ForbiddenException extends ApiException {
  const ForbiddenException({
    super.message =
        'Forbidden. You do not have permission to perform this action.',
    super.statusCode = 403,
    super.data,
  });
}

/// HTTP 404 Not Found.
class NotFoundException extends ApiException {
  const NotFoundException({
    super.message = 'Resource not found.',
    super.statusCode = 404,
    super.data,
  });
}

/// HTTP 422 Unprocessable Entity carrying Laravel validation errors.
class ValidationException extends ApiException {
  const ValidationException({
    super.message = 'Validation failed.',
    super.statusCode = 422,
    super.data,
    this.errors = const {},
  });

  /// Field name to list of validation messages. Empty when the response did not
  /// contain a parsable Laravel `errors` object.
  final Map<String, List<String>> errors;

  /// Safely extracts Laravel's `errors` object from a decoded response [data].
  ///
  /// Returns an empty map for missing or malformed payloads instead of throwing.
  static Map<String, List<String>> parseErrors(dynamic data) {
    if (data is Map) {
      final rawErrors = data['errors'];
      if (rawErrors is Map) {
        final parsed = <String, List<String>>{};
        rawErrors.forEach((key, value) {
          final field = key.toString();
          if (value is List) {
            parsed[field] = value.map((item) => item.toString()).toList();
          } else if (value != null) {
            parsed[field] = [value.toString()];
          }
        });
        return parsed;
      }
    }
    return const {};
  }
}

/// HTTP 5xx server error. Uses a generic, safe message to avoid leaking
/// internal server details to the UI; the raw payload is still available via
/// [AppException.data] for logging.
class ServerException extends ApiException {
  const ServerException({
    super.message = 'Server error. Please try again later.',
    super.statusCode = 500,
    super.data,
  });
}
