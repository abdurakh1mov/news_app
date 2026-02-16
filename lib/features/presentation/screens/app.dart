import 'package:news_app/core/utils/all_imports.dart';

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
    return MaterialApp.router(
      routerConfig: router,
      localizationsDelegates: _localizationsDelegates,
      supportedLocales: S.delegate.supportedLocales,
      locale: const Locale('uz'),
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: ThemeMode.dark,
      title: 'News-App',
      debugShowCheckedModeBanner: false,
    );
  }
}
