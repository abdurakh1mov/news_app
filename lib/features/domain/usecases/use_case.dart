import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:news_app/core/errors/app_failures.dart';

abstract class UseCase<T, Params> {
  Future<Either<AppFailure, T>> call(Params params);
}

abstract class StreamUseCase<T, Params> {
  Stream<T> call(Params params);
}

class NoParams extends Equatable {
  @override
  List<Object?> get props => [];
}
