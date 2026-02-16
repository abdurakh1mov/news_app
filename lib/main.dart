import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:news_app/core/injector/injector.dart';
import 'package:news_app/core/navigator/app_router.dart';
import 'package:news_app/features/presentation/state_management/main/check_auth/check_auth_cubit.dart';
import 'package:news_app/firebase_options.dart';
import 'package:news_app/features/presentation/screens/app.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);

  await configureDependencies();

  final cubit = getIt<CheckAuthCubit>();
  cubit.checkAuthStatus();

  runApp(App(router: AppRouter(cubit).router));
}
