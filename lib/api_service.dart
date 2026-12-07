import 'dart:typed_data';
import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  final String baseUrl;
  final Duration timeout;
  final Map<String, String> _jsonHeaders = {
    'Accept': 'application/json',
    'Content-Type': 'application/json',
  };

  ApiService({
    this.baseUrl = 'http://127.0.0.1:8123',
    this.timeout = const Duration(seconds: 30),
  });

  void addAuthHeader(String token) {
    _jsonHeaders['Authorization'] = 'Bearer $token';
  }

  void removeAuthHeader() {
    _jsonHeaders.remove('Authorization');
  }

  Future<List<dynamic>> fetchJsonList(String path) async {
    return _request(() => http.get(
          Uri.parse('$baseUrl$path'),
          headers: _jsonHeaders,
        ).timeout(timeout)).then((resp) => 
      resp.body.isEmpty ? [] : _decodeJson(resp.body) as List<dynamic>);
  }

  Future<Map<String, dynamic>> fetchJson(String path) async {
    return _request(() => http.get(
          Uri.parse('$baseUrl$path'),
          headers: _jsonHeaders,
        ).timeout(timeout)).then((resp) => 
      _decodeJson(resp.body) as Map<String, dynamic>);
  }

  Future<Map<String, dynamic>> postJson(String path, Map<String, dynamic> body) async {
    return _request(() => http.post(
          Uri.parse('$baseUrl$path'),
          headers: _jsonHeaders,
          body: jsonEncode(body),
        ).timeout(timeout)).then((resp) => 
      _decodeJson(resp.body) as Map<String, dynamic>);
  }

  Future<Map<String, dynamic>> putJson(String path, Map<String, dynamic> body) async {
    return _request(() => http.put(
          Uri.parse('$baseUrl$path'),
          headers: _jsonHeaders,
          body: jsonEncode(body),
        ).timeout(timeout)).then((resp) => 
      _decodeJson(resp.body) as Map<String, dynamic>);
  }

  Future<void> deleteJson(String path) async {
    await _request(() => http.delete(
          Uri.parse('$baseUrl$path'),
          headers: _jsonHeaders,
        ).timeout(timeout));
  }

  Future<http.Response> _request(Future<http.Response> Function() fn) async {
    try {
      final resp = await fn();
      if (resp.statusCode >= 200 && resp.statusCode < 300) {
        return resp;
      }
      throw ApiException(
        'Request failed with status ${resp.statusCode}',
        statusCode: resp.statusCode,
        body: resp.body,
      );
    } on http.ClientException catch (e) {
      throw ApiException('Network error: ${e.message}', cause: e);
    } on FormatException catch (e) {
      throw ApiException('Invalid response format', cause: e);
    }
  }

  dynamic _decodeJson(String body) {
    try {
      return jsonDecode(body);
    } on FormatException catch (e) {
      throw ApiException('Failed to parse JSON response', cause: e);
    }
  }

  /// Decode a base64 string (data URI or raw) into bytes for display.
  static Uint8List? decodeBase64(String? raw) {
    if (raw == null || raw.isEmpty) return null;
    String value = raw.trim();
    if (value.contains(',')) {
      value = value.substring(value.indexOf(',') + 1);
    }
    try {
      return base64.decode(value);
    } catch (_) {
      return null;
    }
  }
}

class ApiException implements Exception {
  final String message;
  final int? statusCode;
  final String? body;
  final Object? cause;

  const ApiException(this.message, {this.statusCode, this.body, this.cause});

  @override
  String toString() => 'ApiException: $message (status: $statusCode)';
}