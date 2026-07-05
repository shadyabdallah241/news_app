import 'package:flutter/material.dart';

class AppThemes {
  static const Color dark = Color(0xFF171717);
  static const Color grey = Color(0xFFA0A0A0);
  static const Color white = Colors.white;
  static final lightTheme = ThemeData(
    useMaterial3: true,
    colorScheme: const ColorScheme(
      brightness: .light,
      primary: white,
      onPrimary: dark,
      secondary: grey,
      onSecondary: dark,
      error: Colors.red,
      onError: white,
      surface: white,
      onSurface: dark,
    ),
    scaffoldBackgroundColor: white,
  );

  static final darkTheme = ThemeData(
    useMaterial3: true,
    colorScheme: const ColorScheme(
      brightness: .light,
      onPrimary: white,
      primary: dark,
      onSecondary: white,
      secondary: grey,
      error: Colors.red,
      onError: white,
      surface: white,
      onSurface: dark,
    ),
    scaffoldBackgroundColor: dark,
    appBarTheme: AppBarTheme(backgroundColor: dark),
  );
}
