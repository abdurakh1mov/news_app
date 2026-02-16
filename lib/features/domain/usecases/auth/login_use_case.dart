import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:news_app/core/errors/app_failures.dart';
import 'package:news_app/features/domain/repositories/auth_repository.dart';
import 'package:news_app/features/domain/usecases/use_case.dart';

@injectable
class LoginUseCase implements UseCase<void, LoginParams> {
  LoginUseCase(this._repository);
  final AuthRepository _repository;

  @override
  Future<Either<AppFailure, void>> call(LoginParams params) {
    return _repository.signInWithEmailAndPassword(
      email: params.email,
      password: params.password,
    );
  }
}

class LoginParams {
  LoginParams({required this.email, required this.password});
  final String email;
  final String password;
}
