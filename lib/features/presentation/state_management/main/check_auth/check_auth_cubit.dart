import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:news_app/features/domain/repositories/shared_pref_repository.dart';

part 'check_auth_state.dart';
part 'check_auth_cubit.freezed.dart';

@lazySingleton
class CheckAuthCubit extends Cubit<CheckAuthState> {
  CheckAuthCubit(this._repository) : super(const _CheckAuthState());

  final SharedPrefRepository _repository;

  Future<void> checkAuthStatus() async {
    final isLogged = await _repository.isLoggedIn();

    if (isLogged) {
      emit(state.copyWith(status: CheckAuthStatus.authenticated));
    } else {
      emit(state.copyWith(status: CheckAuthStatus.unauthenticated));
    }
  }

  Future<void> loggedIn() async {
    emit(state.copyWith(status: CheckAuthStatus.authenticated));
    await _repository.loggedIn(true);
  }

  Future<void> loggedOut() async {
    await _repository.clearUserData();
    emit(state.copyWith(status: CheckAuthStatus.unauthenticated));
  }
}
