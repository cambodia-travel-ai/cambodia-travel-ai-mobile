import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:cambodia_travel_ai_mobile/core/constants/api_constants.dart';
import 'package:cambodia_travel_ai_mobile/core/constants/app_constants.dart';
import 'package:cambodia_travel_ai_mobile/services/token_storage.dart';

class ApiResponse {
  final int statusCode;
  final dynamic data;

  const ApiResponse({
    required this.statusCode,
    required this.data,
  });
}

class ApiException implements Exception {
  final String message;
  final int? statusCode;
  final Map<String, dynamic>? errors;

  const ApiException({
    required this.message,
    this.statusCode,
    this.errors,
  });

  @override
  String toString() => message;
}

class ApiClient {
  ApiClient._();

  static http.Client _client = http.Client();
  static void Function()? _onUnauthorized;

  static void setClient(http.Client client) {
    _client = client;
  }

  static void setUnauthorizedHandler(void Function()? handler) {
    _onUnauthorized = handler;
  }

  static Uri _buildUri(String path, [Map<String, dynamic>? queryParameters]) {
    final base = AppConstants.baseUrl.endsWith('/')
        ? AppConstants.baseUrl.substring(0, AppConstants.baseUrl.length - 1)
        : AppConstants.baseUrl;
    final normalizedPath = path.startsWith('/') ? path : '/$path';
    final uri = Uri.parse('$base$normalizedPath');
    if (queryParameters == null || queryParameters.isEmpty) {
      return uri;
    }
    return uri.replace(
      queryParameters: queryParameters.map(
        (key, value) => MapEntry(key, value.toString()),
      ),
    );
  }

  static Future<Map<String, String>> _buildHeaders([
    Map<String, String>? extraHeaders,
  ]) async {
    final headers = <String, String>{
      'Accept': 'application/json',
      'Content-Type': 'application/json',
    };

    final token = await TokenStorage.instance.getToken();
    if (token != null && token.isNotEmpty) {
      headers['Authorization'] = 'Bearer $token';
    }

    final locale = await TokenStorage.instance.getLocale();
    headers['Accept-Language'] = locale;

    if (extraHeaders != null) {
      headers.addAll(extraHeaders);
    }
    return headers;
  }

  static dynamic _decodeBody(String body) {
    final trimmed = body.trim();
    if (trimmed.isEmpty) return <String, dynamic>{};
    if (trimmed.startsWith('{') || trimmed.startsWith('[')) {
      try {
        return jsonDecode(trimmed);
      } catch (_) {
        return trimmed;
      }
    }
    return trimmed;
  }

  static ApiResponse _handleResponse(http.Response response) {
    final data = _decodeBody(response.body);
    final statusCode = response.statusCode;

    if (statusCode >= 200 && statusCode < 300) {
      return ApiResponse(statusCode: statusCode, data: data);
    }

    if (statusCode == 401) {
      _onUnauthorized?.call();
    }

    if (data is Map<String, dynamic>) {
      final errors = data['errors'] is Map<String, dynamic>
          ? data['errors'] as Map<String, dynamic>
          : null;

      if (errors != null && errors.isNotEmpty) {
        final firstField = errors.values.first;
        if (firstField is List && firstField.isNotEmpty) {
          throw ApiException(
            message: firstField.first.toString(),
            statusCode: statusCode,
            errors: errors,
          );
        }
      }

      final message =
          data['message']?.toString() ?? data['error']?.toString();
      if (message != null && message.isNotEmpty) {
        throw ApiException(
          message: message,
          statusCode: statusCode,
          errors: errors,
        );
      }
    }

    if (statusCode == 401) {
      throw const ApiException(
        message: 'Your session has expired or your credentials are invalid.',
        statusCode: 401,
      );
    }

    if (statusCode == 422) {
      throw const ApiException(
        message: 'Please check the information you entered and try again.',
        statusCode: 422,
      );
    }

    if (statusCode >= 500) {
      throw ApiException(
        message:
            'The server is temporarily unavailable. Please try again later.',
        statusCode: statusCode,
      );
    }

    throw ApiException(
      message: 'Something went wrong. Please try again.',
      statusCode: statusCode,
    );
  }

  static Future<ApiResponse> _send(
    Future<http.Response> Function() requestFn,
  ) async {
    try {
      final response = await requestFn().timeout(ApiConstants.receiveTimeout);
      return _handleResponse(response);
    } on ApiException {
      rethrow;
    } on TimeoutException {
      throw const ApiException(
        message: 'Connection timed out. Please check your internet connection.',
      );
    } on SocketException {
      throw const ApiException(
        message: 'Unable to reach the server. Please check your connection.',
      );
    } on http.ClientException {
      throw const ApiException(
        message: 'Unable to reach the server. Please check your connection.',
      );
    } catch (_) {
      throw const ApiException(
        message: 'Something went wrong. Please try again.',
      );
    }
  }

  static Future<ApiResponse> get(
    String path, {
    Map<String, dynamic>? queryParameters,
    Map<String, String>? headers,
  }) async {
    final uri = _buildUri(path, queryParameters);
    final reqHeaders = await _buildHeaders(headers);
    return _send(() => _client.get(uri, headers: reqHeaders));
  }

  static Future<ApiResponse> post(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Map<String, String>? headers,
  }) async {
    final uri = _buildUri(path, queryParameters);
    final reqHeaders = await _buildHeaders(headers);
    final body = data != null ? jsonEncode(data) : null;
    return _send(() => _client.post(uri, headers: reqHeaders, body: body));
  }

  static Future<ApiResponse> put(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Map<String, String>? headers,
  }) async {
    final uri = _buildUri(path, queryParameters);
    final reqHeaders = await _buildHeaders(headers);
    final body = data != null ? jsonEncode(data) : null;
    return _send(() => _client.put(uri, headers: reqHeaders, body: body));
  }

  static Future<ApiResponse> patch(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Map<String, String>? headers,
  }) async {
    final uri = _buildUri(path, queryParameters);
    final reqHeaders = await _buildHeaders(headers);
    final body = data != null ? jsonEncode(data) : null;
    return _send(() => _client.patch(uri, headers: reqHeaders, body: body));
  }

  static Future<ApiResponse> delete(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Map<String, String>? headers,
  }) async {
    final uri = _buildUri(path, queryParameters);
    final reqHeaders = await _buildHeaders(headers);
    final body = data != null ? jsonEncode(data) : null;
    return _send(() => _client.delete(uri, headers: reqHeaders, body: body));
  }
}
