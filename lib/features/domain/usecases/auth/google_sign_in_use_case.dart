import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:news_app/core/errors/app_failures.dart';
import 'package:news_app/features/domain/repositories/auth_repository.dart';
import 'package:news_app/features/domain/usecases/use_case.dart';

@injectable
class GoogleSignInUseCase implements UseCase<void, NoParams> {
  GoogleSignInUseCase(this._repository);
  final AuthRepository _repository;

  @override
  Future<Either<AppFailure, void>> call(NoParams? params) {
    return _repository.signInWithGoogle();
  }
}

class NoParams {}
