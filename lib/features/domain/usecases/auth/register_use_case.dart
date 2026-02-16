import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:news_app/core/errors/app_failures.dart';
import 'package:news_app/features/domain/repositories/auth_repository.dart';
import 'package:news_app/features/domain/usecases/use_case.dart';

@injectable
class RegisterUseCase implements UseCase<void, RegisterParams> {
  RegisterUseCase(this._repository);
  final AuthRepository _repository;

  @override
  Future<Either<AppFailure, void>> call(RegisterParams params) {
    return _repository.createUserWithEmailAndPassword(
      email: params.email,
      password: params.password,
    );
  }
}

class RegisterParams {
  RegisterParams({required this.email, required this.password});
  final String email;
  final String password;
}
