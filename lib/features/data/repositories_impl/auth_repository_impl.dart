import 'package:dartz/dartz.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:injectable/injectable.dart';
import 'package:news_app/core/errors/app_failures.dart';
import 'package:news_app/core/errors/error_handler.dart';
import 'package:news_app/features/data/services/auth_service.dart';
import 'package:news_app/features/domain/repositories/auth_repository.dart';

@Injectable(as: AuthRepository)
class AuthRepositoryImpl implements AuthRepository {
  AuthRepositoryImpl(this._authService);
  final AuthService _authService;

  @override
  Future<Either<AppFailure, void>> signInWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    try {
      await _authService.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      return const Right(null);
    } on FirebaseAuthException catch (e) {
      return Left(_handleFirebaseAuthException(e));
    } catch (e) {
      return Left(ErrorHandler.handleException(e));
    }
  }

  @override
  Future<Either<AppFailure, void>> createUserWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    try {
      await _authService.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      return const Right(null);
    } on FirebaseAuthException catch (e) {
      return Left(_handleFirebaseAuthException(e));
    } catch (e) {
      return Left(ErrorHandler.handleException(e));
    }
  }

  @override
  Future<Either<AppFailure, void>> signInWithGoogle() async {
    try {
      await _authService.signInWithGoogle();
      return const Right(null);
    } on FirebaseAuthException catch (e) {
      return Left(_handleFirebaseAuthException(e));
    } catch (e) {
      return Left(ErrorHandler.handleException(e));
    }
  }

  @override
  Future<Either<AppFailure, void>> sendPasswordResetEmail({
    required String email,
  }) async {
    try {
      await _authService.sendPasswordResetEmail(email: email);
      return const Right(null);
    } on FirebaseAuthException catch (e) {
      return Left(_handleFirebaseAuthException(e));
    } catch (e) {
      return Left(ErrorHandler.handleException(e));
    }
  }

  @override
  Future<Either<AppFailure, void>> signOut() async {
    try {
      await _authService.signOut();
      return const Right(null);
    } catch (e) {
      return Left(ErrorHandler.handleException(e));
    }
  }

  AuthFailure _handleFirebaseAuthException(FirebaseAuthException e) {
    switch (e.code) {
      case 'user-not-found':
        return const AuthFailure('No user found for that email');
      case 'wrong-password':
        return const AuthFailure('Wrong password provided');
      case 'email-already-in-use':
        return const AuthFailure('The account already exists for that email');
      case 'weak-password':
        return const AuthFailure('The password provided is too weak');
      case 'invalid-email':
        return const AuthFailure('The email address is not valid');
      case 'user-disabled':
        return const AuthFailure('This user account has been disabled');
      case 'too-many-requests':
        return const AuthFailure('Too many requests. Try again later');
      default:
        return AuthFailure('Authentication failed: ${e.message}');
    }
  }
}
