import 'package:dio/dio.dart';
import 'package:news_app/core/errors/app_exceptions.dart';
import 'package:news_app/core/errors/app_failures.dart';

class ErrorHandler {
  const ErrorHandler._();
  static AppFailure handleException(Object exception) {
    switch (exception.runtimeType) {
      case const (NetworkException):
        final e = exception as NetworkException;
        return NetworkFailure(e.message, e.details);

      case const (ServerException):
        final e = exception as ServerException;
        return ServerFailure(e.message, e.statusCode, e.details);

      case const (ParsingException):
        final e = exception as ParsingException;
        return DataFailure(e.message, e.details);

      case const (CacheException):
        final e = exception as CacheException;
        return CacheFailure(e.message, e.details);

      case const (AuthException):
        final e = exception as AuthException;
        return AuthFailure(e.message, e.details);

      case const (TimeoutException):
        final e = exception as TimeoutException;
        return NetworkFailure(e.message, e.details);

      default:
        return UnknownFailure(
          'Unexpected error occurred',
          exception.toString(),
        );
    }
  }

  static AppException handleDioException(DioException dioException) {
    switch (dioException.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return const TimeoutException('Request timeout');

      case DioExceptionType.connectionError:
        return const NetworkException('Connection error');

      case DioExceptionType.badResponse:
        final statusCode = dioException.response?.statusCode ?? 500;
        final message =
            dioException.response?.data?.toString() ?? 'Server error';
        return ServerException('Server error', statusCode, message);

      case DioExceptionType.cancel:
        return const NetworkException('Request was cancelled');

      case DioExceptionType.badCertificate:
        return const NetworkException('SSL certificate error');

      case DioExceptionType.unknown:
        return NetworkException('Network error', dioException.message);
    }
  }
}
