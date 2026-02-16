abstract class AppException implements Exception {
  const AppException(this.message, [this.details]);
  final String message;
  final String? details;

  @override
  String toString() => details != null ? '$message: $details' : message;
}

class NetworkException extends AppException {
  const NetworkException(super.message, [super.details]);
}

class ServerException extends AppException {
  const ServerException(super.message, this.statusCode, [super.details]);
  final int statusCode;
}

class ParsingException extends AppException {
  const ParsingException(super.message, [super.details]);
}

class CacheException extends AppException {
  const CacheException(super.message, [super.details]);
}

class AuthException extends AppException {
  const AuthException(super.message, [super.details]);
}

class TimeoutException extends AppException {
  const TimeoutException(super.message, [super.details]);
}
