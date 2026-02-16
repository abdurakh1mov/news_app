import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:news_app/features/domain/repositories/shared_pref_repository.dart';
import 'package:news_app/features/domain/usecases/auth/google_sign_in_use_case.dart';

part 'google_sign_in_state.dart';
part 'google_sign_in_cubit.freezed.dart';

@injectable
class GoogleSignInCubit extends Cubit<GoogleSignInState> {
  GoogleSignInCubit(this._googleSignInUseCase, this._sharedPrefRepository)
    : super(const GoogleSignInState.initial());
  final GoogleSignInUseCase _googleSignInUseCase;
  final SharedPrefRepository _sharedPrefRepository;

  Future<void> signInWithGoogle() async {
    emit(const GoogleSignInState.loading());
    final result = await _googleSignInUseCase(NoParams());
    result.fold((failure) => emit(GoogleSignInState.error(failure.message)), (
      _,
    ) {
      emit(const GoogleSignInState.success());
      _sharedPrefRepository.loggedIn(true);
    });
  }
}
