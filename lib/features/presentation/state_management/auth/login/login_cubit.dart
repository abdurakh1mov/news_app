import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:news_app/features/domain/repositories/shared_pref_repository.dart';
import 'package:news_app/features/domain/usecases/auth/login_use_case.dart';

part 'login_state.dart';
part 'login_cubit.freezed.dart';

/// The [LoginCubit] manages the state of the login process, including loading, success, and error states.
/// It uses the [LoginUseCase] to perform the login operation and emits appropriate states based on the result.

@injectable
class LoginCubit extends Cubit<LoginState> {
  LoginCubit(this._loginUseCase, this._sharedPrefRepository)
    : super(const LoginState.initial());
  final LoginUseCase _loginUseCase;
  final SharedPrefRepository _sharedPrefRepository;

  Future<void> login({required String email, required String password}) async {
    // Emit a loading state to indicate that the login process has started
    emit(const LoginState.loading());

    // Call the login use case with the provided email and password, and await the result
    final result = await _loginUseCase(
      LoginParams(email: email, password: password),
    );
    result.fold(
      // Handle failure case by emitting an error state with the failure message
      (failure) => emit(LoginState.error(failure.message)),
      // Handle success case by emitting a success state
      (_) {
        emit(const LoginState.success());
        // Mark the user as logged in in the shared preferences
        _sharedPrefRepository.loggedIn(true);
      },
    );
  }
}
