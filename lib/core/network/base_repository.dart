import 'package:dartz/dartz.dart';
import 'package:flutter/foundation.dart';
import 'package:news_app/core/errors/app_exceptions.dart';
import 'package:news_app/core/errors/app_failures.dart';
import 'package:news_app/core/errors/error_handler.dart';

abstract class BaseRepository {
  const BaseRepository();
  Future<Either<AppFailure, T>> safeCall<T>(Future<T> Function() call) async {
    try {
      final result = await call();
      return Right(result);
    } on AppException catch (e) {
      if (kDebugMode) debugPrint('AppException: ${e.toString()}');
      return Left(ErrorHandler.handleException(e));
      // ignore: avoid_catches_without_on_clauses
    } catch (e, s) {
      if (kDebugMode) debugPrint('Unexpected error: $e\n$s');
      return Left(UnknownFailure('Unexpected error', e.toString()));
    }
  }
}
