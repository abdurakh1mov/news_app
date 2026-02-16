import 'package:equatable/equatable.dart';

abstract class AppFailure extends Equatable {
  const AppFailure(this.message, [this.details]);
  final String message;
  final String? details;

  @override
  List<Object?> get props => [message, details];

  @override
  String toString() => details != null ? '$message: $details' : message;
}

class NetworkFailure extends AppFailure {
  const NetworkFailure(super.message, [super.details]);
}

class ServerFailure extends AppFailure {
  const ServerFailure(super.message, this.statusCode, [super.details]);
  final int statusCode;

  @override
  List<Object?> get props => [message, statusCode, details];
}

class DataFailure extends AppFailure {
  const DataFailure(super.message, [super.details]);
}

class CacheFailure extends AppFailure {
  const CacheFailure(super.message, [super.details]);
}

class AuthFailure extends AppFailure {
  const AuthFailure(super.message, [super.details]);
}

class ValidationFailure extends AppFailure {
  const ValidationFailure(super.message, [super.details]);
}

class UnknownFailure extends AppFailure {
  const UnknownFailure(super.message, [super.details]);
}
