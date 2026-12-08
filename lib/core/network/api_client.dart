import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;

import 'api_config.dart';
import 'api_exception.dart';

/// Centralized HTTP client for all API requests, built on `package:http`.
///
/// ## Client ownership
/// * When no [client] is supplied, this instance creates and **owns** the
///   underlying [http.Client]. Call [close] to release it.
/// * When a [client] is injected (e.g. a shared client or a `MockClient` in
///   tests), the caller retains ownership and [close] will **not** close it.
///
/// A single instance should be reused across the app; do not create a new
/// [ApiClient] per request.
class ApiClient {
  ApiClient({http.Client? client, String? baseUrl})
    : _client = client ?? http.Client(),
      _ownsClient = client == null,
      _baseUrl = baseUrl?.trim();

  final http.Client _client;
  final bool _ownsClient;

  /// Optional base URL override. When `null`, [ApiConfig.baseUrl] is used.
  final String? _baseUrl;

  /// Performs a GET request. Query parameters are appended to the URL.
  Future<dynamic> get(
    String endpoint, {
    Map<String, dynamic>? queryParameters,
    String? token,
    Map<String, String>? headers,
  }) {
    return _send(
      'GET',
      endpoint,
      queryParameters: queryParameters,
      token: token,
      headers: headers,
    );
  }

  /// Performs a POST request with an optional JSON [body].
  Future<dynamic> post(
    String endpoint, {
    Object? body,
    Map<String, dynamic>? queryParameters,
    String? token,
    Map<String, String>? headers,
  }) {
    return _send(
      'POST',
      endpoint,
      body: body,
      queryParameters: queryParameters,
      token: token,
      headers: headers,
    );
  }

  /// Performs a PUT request with an optional JSON [body].
  Future<dynamic> put(
    String endpoint, {
    Object? body,
    Map<String, dynamic>? queryParameters,
    String? token,
    Map<String, String>? headers,
  }) {
    return _send(
      'PUT',
      endpoint,
      body: body,
      queryParameters: queryParameters,
      token: token,
      headers: headers,
    );
  }

  /// Performs a PATCH request with an optional JSON [body].
  Future<dynamic> patch(
    String endpoint, {
    Object? body,
    Map<String, dynamic>? queryParameters,
    String? token,
    Map<String, String>? headers,
  }) {
    return _send(
      'PATCH',
      endpoint,
      body: body,
      queryParameters: queryParameters,
      token: token,
      headers: headers,
    );
  }

  /// Performs a DELETE request.
  Future<dynamic> delete(
    String endpoint, {
    Map<String, dynamic>? queryParameters,
    String? token,
    Map<String, String>? headers,
  }) {
    return _send(
      'DELETE',
      endpoint,
      queryParameters: queryParameters,
      token: token,
      headers: headers,
    );
  }

  /// Releases the underlying [http.Client] if (and only if) it is owned by
  /// this instance. Injected clients are left open for their owners to manage.
  void close() {
    if (_ownsClient) {
      _client.close();
    }
  }

  Future<dynamic> _send(
    String method,
    String endpoint, {
    Map<String, dynamic>? queryParameters,
    Object? body,
    String? token,
    Map<String, String>? headers,
  }) async {
    final uri = _buildUri(endpoint, queryParameters);
    final request = http.Request(method, uri);

    // Default JSON accept header.
    request.headers['Accept'] = 'application/json';

    if (token != null && token.isNotEmpty) {
      request.headers['Authorization'] = 'Bearer $token';
    }

    if (headers != null && headers.isNotEmpty) {
      request.headers.addAll(headers);
    }

    if (body != null) {
      request.headers['Content-Type'] = 'application/json';
      request.body = body is String ? body : jsonEncode(body);
    }

    try {
      final streamedResponse = await _client.send(request);
      final response = await http.Response.fromStream(streamedResponse);
      return _handleResponse(response);
    } on ApiException {
      rethrow;
    } on SocketException catch (e) {
      throw ApiException(
        message: e.message.isEmpty ? 'Network error' : e.message,
      );
    } on http.ClientException catch (e) {
      throw ApiException(message: e.message);
    } on TimeoutException catch (e) {
      throw ApiException(message: e.message ?? 'Request timed out');
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  dynamic _handleResponse(http.Response response) {
    final status = response.statusCode;
    final success = _isSuccess(status);
    final body = response.body;

    // Empty body (e.g. HTTP 204) is valid for successful requests.
    if (body.isEmpty) {
      if (success) return null;
      throw ApiException(
        message: _defaultMessageFor(status),
        statusCode: status,
      );
    }

    dynamic decoded;
    var isJson = false;
    try {
      decoded = jsonDecode(body);
      isJson = true;
    } on FormatException {
      // Preserve non-JSON bodies (e.g. HTML or plain text).
      decoded = body;
    }

    if (success) {
      return decoded;
    }

    throw ApiException(
      message:
          _extractMessage(isJson ? decoded : null) ??
          _defaultMessageFor(status),
      statusCode: status,
      data: decoded,
    );
  }

  Uri _buildUri(String endpoint, Map<String, dynamic>? queryParameters) {
    final uri = Uri.parse(_resolveUrl(endpoint));
    if (queryParameters == null || queryParameters.isEmpty) {
      return uri;
    }

    final params = <String, String>{...uri.queryParameters};
    queryParameters.forEach((key, value) {
      if (value != null) {
        params[key] = value.toString();
      }
    });
    return uri.replace(queryParameters: params);
  }

  String _resolveUrl(String endpoint) {
    final base = _normalizedBase;

    var path = endpoint.trim();
    while (path.startsWith('/')) {
      path = path.substring(1);
    }
    while (path.endsWith('/')) {
      path = path.substring(0, path.length - 1);
    }

    return path.isEmpty ? base : '$base/$path';
  }

  /// Normalizes the base URL so it never ends with a trailing slash and always
  /// contains the `/api` prefix exactly once.
  String get _normalizedBase {
    var base = _baseUrl ?? '';
    if (base.isEmpty) {
      base = ApiConfig.baseUrl.trim();
    }
    while (base.endsWith('/')) {
      base = base.substring(0, base.length - 1);
    }
    if (!base.endsWith('/api')) {
      base = '$base/api';
    }
    return base;
  }

  bool _isSuccess(int status) => status >= 200 && status < 300;

  String? _extractMessage(dynamic decoded) {
    if (decoded is Map) {
      final message = decoded['message'];
      if (message is String && message.isNotEmpty) return message;
      final error = decoded['error'];
      if (error is String && error.isNotEmpty) return error;
    }
    return null;
  }

  String _defaultMessageFor(int status) {
    switch (status) {
      case 401:
        return 'Unauthorized. Please log in again.';
      case 403:
        return 'Forbidden. You do not have permission to perform this action.';
      case 404:
        return 'Resource not found.';
      case 422:
        return 'Validation failed.';
      case 500:
        return 'Server error. Please try again later.';
      default:
        return 'Request failed with status $status.';
    }
  }
}
