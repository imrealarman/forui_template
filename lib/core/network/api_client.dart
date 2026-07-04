import 'package:dio/dio.dart';

import 'package:base_flutter/core/config/app_config.dart';
import 'package:base_flutter/core/error/failure.dart';

/// Thrown when an API request fails.
final class ApiException implements Exception {
  const ApiException(this.failure);

  final Failure failure;

  @override
  String toString() => failure.message;
}

/// Configured [Dio] client for the app.
final class ApiClient {
  ApiClient({Dio? dio})
    : _dio =
          dio ??
          Dio(
            BaseOptions(
              baseUrl: AppConfig.apiBaseUrl,
              connectTimeout: AppConfig.requestTimeout,
              receiveTimeout: AppConfig.requestTimeout,
              headers: const {'Accept': 'application/json'},
            ),
          ) {
    if (AppConfig.env.isDev) {
      _dio.interceptors.add(
        LogInterceptor(requestBody: true, responseBody: true),
      );
    }
  }

  final Dio _dio;

  Dio get dio => _dio;

  Future<Response<T>> get<T>(
    String path, {
    Map<String, dynamic>? queryParameters,
  }) async {
    try {
      return await _dio.get<T>(path, queryParameters: queryParameters);
    } on DioException catch (error) {
      throw ApiException(_mapError(error));
    }
  }

  Failure _mapError(DioException error) => switch (error.type) {
    DioExceptionType.connectionTimeout ||
    DioExceptionType.sendTimeout ||
    DioExceptionType.receiveTimeout ||
    DioExceptionType.connectionError => const NetworkFailure(),
    DioExceptionType.badResponse => ServerFailure(
      'Server error (${error.response?.statusCode})',
    ),
    _ => UnknownFailure(error.message ?? 'Unknown error'),
  };
}
