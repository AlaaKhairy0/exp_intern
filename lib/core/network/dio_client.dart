import 'package:dio/dio.dart';
import 'package:exp_intern_app/core/network/api_endpoints.dart';
import 'package:injectable/injectable.dart';

import 'interceptors/app_headers_interceptor.dart';
import 'interceptors/logger_interceptor.dart';

@lazySingleton
class DioClient {
  final Dio _dio;

  DioClient()
      : _dio = Dio(
    BaseOptions(
      baseUrl: ApiEndpoints.baseUrl,
      connectTimeout: const Duration(seconds: 480),
      receiveTimeout: const Duration(seconds: 480),
    ),
  ) {
    _dio.interceptors.add(AppHeadersInterceptor());
    _dio.interceptors.add(NetworkLoggerInterceptor());
    _dio.interceptors.add(LogInterceptor(requestBody: true, responseBody: true,requestHeader: true,));
  }
  Future<Response> post(
      String path, {
        dynamic data,
        Map<String, dynamic>? queryParameters,
        Options? options,
      }) async {
    try {
      final response = await _dio.post(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
      );
      return response;
    } on DioException catch (e) {
      rethrow;
    }
  }

  Future<Response> get(
      String path, {
        Map<String, dynamic>? queryParameters,
        Options? options,
      }) async {
    try {
      final response = await _dio.get(
        path,
        queryParameters: queryParameters,
        options: options,
      );
      return response;
    } on DioException catch (e) {
      rethrow;
    }
  }
}