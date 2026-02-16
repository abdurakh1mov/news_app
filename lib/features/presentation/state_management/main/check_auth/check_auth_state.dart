part of 'check_auth_cubit.dart';

enum CheckAuthStatus {
  initial, // Ilova ochilishi bilan (Splash screen paytida)
  authenticated, // Token bor, user kirgan
  unauthenticated, // Token yo'q, login sahifasiga o'tish kerak
}

@freezed
abstract class CheckAuthState with _$CheckAuthState {
  const factory CheckAuthState({
    @Default(CheckAuthStatus.initial) CheckAuthStatus status,
  }) = _CheckAuthState;
}
