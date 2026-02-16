import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:news_app/core/errors/app_failures.dart';
import 'package:news_app/features/domain/repositories/auth_repository.dart';
import 'package:news_app/features/domain/usecases/use_case.dart';

@injectable
class ResetPasswordUseCase implements UseCase<void, ResetPasswordParams> {
  ResetPasswordUseCase(this._repository);
  final AuthRepository _repository;

  @override
  Future<Either<AppFailure, void>> call(ResetPasswordParams params) {
    return _repository.sendPasswordResetEmail(email: params.email);
  }
}

class ResetPasswordParams {
  ResetPasswordParams({required this.email});
  final String email;
}
