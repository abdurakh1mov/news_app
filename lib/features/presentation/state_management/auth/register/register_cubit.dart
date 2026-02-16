import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:news_app/features/domain/repositories/shared_pref_repository.dart';
import 'package:news_app/features/domain/usecases/auth/register_use_case.dart';

part 'register_state.dart';
part 'register_cubit.freezed.dart';

@injectable
class RegisterCubit extends Cubit<RegisterState> {
  RegisterCubit(this._registerUseCase, this._sharedPrefRepository)
    : super(const RegisterState.initial());
  final RegisterUseCase _registerUseCase;
  final SharedPrefRepository _sharedPrefRepository;

  Future<void> register({
    required String email,
    required String password,
  }) async {
    emit(const RegisterState.loading());
    final result = await _registerUseCase(
      RegisterParams(email: email, password: password),
    );
    result.fold((failure) => emit(RegisterState.error(failure.message)), (_) {
      emit(const RegisterState.success());
      _sharedPrefRepository.loggedIn(true);
    });
  }
}
