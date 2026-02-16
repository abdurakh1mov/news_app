import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:news_app/features/domain/usecases/auth/reset_password_use_case.dart';

part 'forgot_password_state.dart';
part 'forgot_password_cubit.freezed.dart';

@injectable
class ResetPasswordCubit extends Cubit<ResetPasswordState> {
  ResetPasswordCubit(this._resetPasswordUseCase)
    : super(const ResetPasswordState.initial());
  final ResetPasswordUseCase _resetPasswordUseCase;

  Future<void> resetPassword({required String email}) async {
    emit(const ResetPasswordState.loading());
    final result = await _resetPasswordUseCase(
      ResetPasswordParams(email: email),
    );
    result.fold(
      (failure) => emit(ResetPasswordState.error(failure.message)),
      (_) => emit(const ResetPasswordState.success()),
    );
  }
}
