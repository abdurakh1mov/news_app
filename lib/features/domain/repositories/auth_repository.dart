import 'package:dartz/dartz.dart';
import 'package:news_app/core/errors/app_failures.dart';

abstract interface class AuthRepository {
  Future<Either<AppFailure, void>> signInWithEmailAndPassword({
    required String email,
    required String password,
  });

  Future<Either<AppFailure, void>> createUserWithEmailAndPassword({
    required String email,
    required String password,
  });

  Future<Either<AppFailure, void>> signInWithGoogle();

  Future<Either<AppFailure, void>> sendPasswordResetEmail({
    required String email,
  });

  Future<Either<AppFailure, void>> signOut();
}
