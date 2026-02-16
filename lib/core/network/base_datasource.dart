import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:news_app/core/errors/app_exceptions.dart';

abstract class BaseDataSource {
  BaseDataSource(this.dio);
  final Dio dio;

  /// Единственная точка обработки HTTP запросов
  /// [onHeaders] - опциональный callback для обработки headers
  Future<T> safeApiCall<T>(
    // ignore: strict_raw_type
    Future<Response> Function() apiCall,
    T Function(dynamic data) parser, {
    void Function(Headers headers)? onHeaders,
  }) async {
    try {
      final response = await apiCall();

      // Проверка успешности
      if (response.statusCode == null ||
          response.statusCode! < 200 ||
          response.statusCode! >= 300) {
        throw ServerException(
          'Server error',
          response.statusCode ?? 500,
          response.data?.toString(),
        );
      }

      // Проверка данных
      if (response.data == null) {
        throw const ParsingException('Response data is null');
      }

      // Обработка headers (если передан callback)
      onHeaders?.call(response.headers);

      // Парсинг
      return parser(response.data);
    } on DioException catch (e) {
      if (kDebugMode) {
        print('🔴 DioException: ${e.type} | ${e.message}');
        print('   Response: ${e.response?.data}');
      }

      // Конвертируем DioException в AppException
      throw _handleDioException(e);
    } on AppException {
      // Уже наше исключение - пробрасываем дальше
      rethrow;
    } on FormatException catch (e) {
      if (kDebugMode) print('🔴 FormatException: $e');
      throw ParsingException('JSON parsing error', e.toString());
    } on TypeError catch (e) {
      if (kDebugMode) print('🔴 TypeError: $e');
      throw ParsingException('Type error', e.toString());
    } catch (e) {
      if (kDebugMode) print('🔴 Unexpected error: $e');
      throw ParsingException('Unexpected parsing error', e.toString());
    }
  }

  /// Конвертация DioException в AppException
  AppException _handleDioException(DioException e) {
    switch (e.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return TimeoutException(
          'Request timeout',
          'Timeout type: ${e.type.name}',
        );

      case DioExceptionType.connectionError:
        return const NetworkException(
          'No internet connection',
          'Please check your network',
        );

      case DioExceptionType.badResponse:
        final statusCode = e.response?.statusCode ?? 500;
        final serverMessage = _extractServerMessage(e.response?.data);

        return ServerException(
          serverMessage ?? 'Server error',
          statusCode,
          e.response?.data?.toString(),
        );

      case DioExceptionType.cancel:
        return const NetworkException('Request cancelled');

      case DioExceptionType.badCertificate:
        return const NetworkException(
          'SSL certificate error',
          'Invalid certificate',
        );

      case DioExceptionType.unknown:
        return NetworkException('Network error', e.message ?? 'Unknown error');
    }
  }

  /// Извлекает сообщение об ошибке из ответа сервера
  String? _extractServerMessage(dynamic data) {
    if (data == null) return null;

    try {
      if (data is Map) {
        return data['message'] ??
            data['error'] ??
            data['msg'] ??
            data['detail'];
      }
      if (data is String) return data;
    } catch (_) {}

    return null;
  }

  // HTTP методы с опциональным callback для headers
  Future<T> get<T>(
    String path,
    T Function(dynamic data) parser, {
    Map<String, dynamic>? queryParameters,
    Map<String, dynamic>? headers,
    void Function(Headers headers)? onHeaders,
  }) async => safeApiCall(
    () => dio.get(
      path,
      queryParameters: queryParameters,
      options: Options(headers: headers),
    ),
    parser,
    onHeaders: onHeaders,
  );

  Future<T> post<T>(
    String path,
    T Function(dynamic data) parser, {
    dynamic body,
    Map<String, dynamic>? queryParameters,
    Map<String, dynamic>? headers,
    void Function(Headers headers)? onHeaders,
  }) async => safeApiCall(
    () => dio.post(
      path,
      data: body,
      queryParameters: queryParameters,
      options: Options(headers: headers),
    ),
    parser,
    onHeaders: onHeaders,
  );

  Future<T> put<T>(
    String path,
    T Function(dynamic data) parser, {
    dynamic body,
    Map<String, dynamic>? queryParameters,
    Map<String, dynamic>? headers,
    void Function(Headers headers)? onHeaders,
  }) async => safeApiCall(
    () => dio.put(
      path,
      data: body,
      queryParameters: queryParameters,
      options: Options(headers: headers),
    ),
    parser,
    onHeaders: onHeaders,
  );

  Future<T> patch<T>(
    String path,
    T Function(dynamic data) parser, {
    dynamic body,
    Map<String, dynamic>? queryParameters,
    Map<String, dynamic>? headers,
    void Function(Headers headers)? onHeaders,
  }) async => safeApiCall(
    () => dio.patch(
      path,
      data: body,
      queryParameters: queryParameters,
      options: Options(headers: headers),
    ),
    parser,
    onHeaders: onHeaders,
  );

  Future<T> delete<T>(
    String path,
    T Function(dynamic data) parser, {
    dynamic body,
    Map<String, dynamic>? queryParameters,
    Map<String, dynamic>? headers,
    void Function(Headers headers)? onHeaders,
  }) async => safeApiCall(
    () => dio.delete(
      path,
      data: body,
      queryParameters: queryParameters,
      options: Options(headers: headers),
    ),
    parser,
    onHeaders: onHeaders,
  );
}
