import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:injectable/injectable.dart';
import 'package:news_app/core/navigator/app_router_refresh_stream.dart';
import 'package:news_app/core/navigator/route_names.dart';
import 'package:news_app/features/presentation/screens/auth/login_screen.dart';
import 'package:news_app/features/presentation/screens/auth/reset_password_screen.dart';
import 'package:news_app/features/presentation/screens/auth/sign_up_screen.dart';
import 'package:news_app/features/presentation/screens/home/home_screen.dart';
import 'package:news_app/features/presentation/screens/main/main_screen.dart';
import 'package:news_app/features/presentation/screens/profile/profile_screen.dart';
import 'package:news_app/features/presentation/screens/search/search_screen.dart';
import 'package:news_app/features/presentation/state_management/main/check_auth/check_auth_cubit.dart';

@lazySingleton
class AppRouter {
  AppRouter(this.checkAuthCubit);
  final _navigatorKey = GlobalKey<NavigatorState>();
  final CheckAuthCubit checkAuthCubit;
  GlobalKey<NavigatorState> get navigatorKey => _navigatorKey;

  late final router = GoRouter(
    navigatorKey: _navigatorKey,
    initialLocation: '/login',
    debugLogDiagnostics: true,
    // 1. AuthCubit o'zgarganda Routerni yangilash
    refreshListenable: GoRouterRefreshStream(checkAuthCubit.stream),

    // 2. Asosiy Redirect logikasi
    redirect: (context, state) {
      final bool isLoggedIn =
          checkAuthCubit.state.status == CheckAuthStatus.authenticated;

      // Foydalanuvchi hozir qayerda?
      final String location = state.uri.toString();

      // Auth sahifalari (login, sign-up, reset-password)
      final bool isOnAuthPages =
          location.startsWith('/login') ||
          location == '/login/sign-up' ||
          location == '/login/reset-password';

      // A) Agar user KIRMAGAN bo'lsa va u Auth sahifalarida BO'LMASA -> Loginga otamiz
      if (!isLoggedIn && !isOnAuthPages) {
        return '/login';
      }

      // B) Agar user KIRGAN bo'lsa va u Auth sahifalarida TURGAN bo'lsa -> Homega otamiz
      if (isLoggedIn && isOnAuthPages) {
        return '/home';
      }

      // C) Boshqa holatlarda o'zi xohlagan joyga ketaveradi
      return null;
    },
    routes: [
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return MainScreen(navigationShell: navigationShell);
        },
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/home',
                name: RouteNames.home,
                builder: (context, state) => HomeScreen.provider(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/search',
                name: RouteNames.search,
                builder: (context, state) => const SearchScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/profile',
                name: RouteNames.profile,
                builder: (context, state) => const ProfileScreen(),
              ),
            ],
          ),
        ],
      ),
      GoRoute(
        path: "/login",
        name: RouteNames.login,
        routes: [
          GoRoute(
            path: "/sign-up",
            name: RouteNames.signUp,
            builder: (context, state) {
              return SignUpScreen.provider();
            },
          ),
          GoRoute(
            path: "/reset-password",
            name: RouteNames.resetPassword,
            builder: (context, state) {
              return ResetPasswordScreen.provider();
            },
          ),
        ],
        builder: (context, state) {
          return LoginScreen.provider();
        },
      ),
    ],
  );
}
