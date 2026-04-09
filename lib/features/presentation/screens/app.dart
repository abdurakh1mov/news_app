import 'package:news_app/core/utils/all_imports.dart';
import 'package:news_app/features/presentation/components/app_lifecycle_wrapper.dart';
import 'package:news_app/features/presentation/state_management/main/settings/settings_cubit.dart';

final GlobalKey<ScaffoldMessengerState> rootScaffoldMessengerKey =
    GlobalKey<ScaffoldMessengerState>();

class App extends StatelessWidget {
  const App({super.key, required this.router});

  final GoRouter router;

  static const List<LocalizationsDelegate<Object>> _localizationsDelegates = [
    GlobalCupertinoLocalizations.delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
    S.delegate,
  ];

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [BlocProvider<SettingsCubit>(create: (_) => getIt())],
      child: AppLifecycleWrapper(
        child: BlocBuilder<SettingsCubit, SettingsState>(
          builder: (context, state) {
            return MaterialApp.router(
              routerConfig: router,
              localizationsDelegates: _localizationsDelegates,
              supportedLocales: S.delegate.supportedLocales,
              locale: state.locale,
              theme: AppTheme.light,
              darkTheme: AppTheme.dark,
              themeMode: state.themeMode,
              title: 'News-App',
              debugShowCheckedModeBanner: false,
            );
          },
        ),
      ),
    );
  }
}
