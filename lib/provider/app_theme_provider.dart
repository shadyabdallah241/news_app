import 'package:flutter/material.dart';

class AppThemeProvider extends ChangeNotifier {
  ThemeMode currentThemeMode = ThemeMode.light;
  ThemeMode get themeMode => currentThemeMode;

  String get getThemeName =>
      currentThemeMode == ThemeMode.dark ? "dark" : "light";

  void changeTheme(ThemeMode newTheme) {
    if (currentThemeMode == newTheme) {
      return;
    }
    currentThemeMode = newTheme;
    notifyListeners();
  }
}
