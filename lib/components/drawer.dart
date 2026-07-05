import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:news/provider/language_provider.dart';
import 'package:news/screens/home_screen.dart';
import 'package:provider/provider.dart';

import '../provider/app_theme_provider.dart';
import '../util/app_text_styles.dart';
import 'custom_menu.dart';

class MyDrawer extends StatelessWidget {
  const MyDrawer({super.key});
  void changeTheme(String? value, themeProvider) {
    if (value == "dark") {
      themeProvider.changeTheme(ThemeMode.dark);
    } else if (value == "light") {
      themeProvider.changeTheme(ThemeMode.light);
    }
  }

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<AppThemeProvider>(context, listen: true);
    final languageProvider = Provider.of<LanguageProvider>(context);
    final colors = Theme.of(context).colorScheme;

    return Drawer(
      child: Column(
        children: [
          Expanded(
            child: Container(
              decoration: BoxDecoration(color: colors.onPrimary),
              child: Center(
                child: Text(
                  "appTitle".tr(),
                  style: AppTextStyles.bold24.copyWith(color: colors.primary),
                ),
              ),
            ),
          ),
          Expanded(
            flex: 3,
            child: Container(
              color: colors.primary,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  crossAxisAlignment: .stretch,
                  children: [
                    SizedBox(height: 16),
                    Row(
                      children: [
                        Icon(Icons.home_filled, color: colors.onPrimary),
                        SizedBox(width: 8),
                        InkWell(
                          onTap: () {
                            Navigator.pushNamed(context, HomeScreen.routName);
                          },
                          child: Text(
                            "goHome".tr(),
                            style: AppTextStyles.bold20.copyWith(
                              color: colors.onPrimary,
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 16),
                    Divider(color: colors.onPrimary, thickness: 1, height: 10),
                    SizedBox(height: 16),
                    Row(
                      children: [
                        Icon(Icons.format_paint, color: colors.onPrimary),
                        SizedBox(width: 8),
                        Text(
                          "theme".tr(),
                          style: AppTextStyles.bold20.copyWith(
                            color: colors.onPrimary,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 12),
                    CustomMenu(
                      label: "theme".tr(),
                      firstItemLabel: "dark".tr(),
                      firstItemValue: "dark",
                      secondItemLabel: "light".tr(),
                      secondItemValue: "light",
                      onSelected: (value) {
                        changeTheme(value, themeProvider);
                      },
                    ),
                    SizedBox(height: 16),
                    Divider(color: colors.onPrimary, thickness: 1, height: 10),
                    SizedBox(height: 24),
                    Row(
                      children: [
                        Icon(Icons.language, color: colors.onPrimary),
                        SizedBox(width: 8),
                        Text(
                          "language".tr(),
                          style: AppTextStyles.bold20.copyWith(
                            color: colors.onPrimary,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 12),
                    CustomMenu(
                      onSelected: (value) {
                        if (value == "arabic") {
                          languageProvider.changeToArabic(context);
                        } else if (value == "english") {
                          languageProvider.changeToEnglish(context);
                        }
                      },
                      label: "language".tr(),
                      firstItemLabel: "english".tr(),
                      firstItemValue: "english",
                      secondItemLabel: "arabic".tr(),
                      secondItemValue: "arabic",
                    ),
                    SizedBox(height: 24),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
