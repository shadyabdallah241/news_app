import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:news/provider/app_theme_provider.dart';
import 'package:news/provider/language_provider.dart';
import 'package:news/screens/home_screen.dart';
import 'package:news/screens/news_details_screen.dart';
import 'package:news/screens/splash_screen.dart';
import 'package:news/util/app_themes.dart';
import 'package:provider/provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();
  runApp(
    EasyLocalization(
      supportedLocales: [Locale("en"), Locale("ar")],
      path: "assets/translations",
      fallbackLocale: Locale("en"),
      startLocale: Locale("en"),
      child: MultiProvider(
        providers: [
          ChangeNotifierProvider(
            create: (_) {
              return LanguageProvider();
            },
          ),
          ChangeNotifierProvider(
            create: (_) {
              return AppThemeProvider();
            },
          ),
        ],
        child: const MyApp(),
      ),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<AppThemeProvider>(context, listen: true);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      localizationsDelegates: context.localizationDelegates,
      supportedLocales: context.supportedLocales,
      locale: context.locale,
      theme: AppThemes.lightTheme,
      darkTheme: AppThemes.darkTheme,
      themeMode: themeProvider.themeMode,
      home: SplashScreen(),
      routes: {
        NewsDetailsScreen.routName: (context) => NewsDetailsScreen(),
        HomeScreen.routName: (context) => HomeScreen(),
      },
    );
  }
}
