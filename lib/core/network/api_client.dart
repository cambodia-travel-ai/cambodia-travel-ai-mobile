import 'package:dio/dio.dart';
import 'package:cambodia_travel_ai_mobile/core/constants/api_constants.dart';

class ApiClient {
  ApiClient._();

  static final Dio _dio = Dio(BaseOptions(
    baseUrl: ApiConstants.baseUrl,
    connectTimeout: ApiConstants.requestTimeout,
    receiveTimeout: ApiConstants.requestTimeout,
    headers: {
      'Accept': 'application/json',
      'Content-Type': 'application/json',
    },
  ));

  static Dio get instance => _dio;

  static Future<void> setAuthToken(String token) {
    _dio.options.headers['Authorization'] = 'Bearer $token';
    return Future.value();
  }

  static Future<void> clearAuthToken() {
    _dio.options.headers.remove('Authorization');
    return Future.value();
  }

  static Future<dynamic> get(String path,
      {Map<String, dynamic>? queryParameters, Options? options}) async {
    final response = await _dio.get(path, queryParameters: queryParameters, options: options);
    return response.data;
  }

  static Future<dynamic> post(String path,
      {dynamic data, Map<String, dynamic>? queryParameters, Options? options}) async {
    final response = await _dio.post(path, data: data, queryParameters: queryParameters, options: options);
    return response.data;
  }

  static Future<dynamic> put(String path,
      {dynamic data, Map<String, dynamic>? queryParameters, Options? options}) async {
    final response = await _dio.put(path, data: data, queryParameters: queryParameters, options: options);
    return response.data;
  }

  static Future<dynamic> delete(String path,
      {Map<String, dynamic>? queryParameters, Options? options}) async {
    final response = await _dio.delete(path, queryParameters: queryParameters, options: options);
    return response.data;
  }
}
