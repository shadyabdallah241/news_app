import 'package:flutter/material.dart';

import '../util/app_text_styles.dart';

class CustomMenu extends StatelessWidget {
  final String label;
  final String firstItemValue;
  final String firstItemLabel;
  final String secondItemValue;
  final String secondItemLabel;
  final void Function(String?)? onSelected;

  const CustomMenu({
    super.key,
    required this.firstItemValue,
    required this.firstItemLabel,
    required this.secondItemValue,
    required this.secondItemLabel,
    required this.label,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return DropdownMenu<String>(
      initialSelection: null,
      textStyle: AppTextStyles.bold20.copyWith(color: colors.onPrimary),
      label: Text(
        label,
        style: AppTextStyles.bold16.copyWith(color: colors.onPrimary),
      ),
      menuStyle: MenuStyle(
        backgroundColor: WidgetStatePropertyAll(colors.primary),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: false,
        fillColor: colors.primary,
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: colors.onPrimary, width: 2),
        ),
      ),
      width: 300,
      dropdownMenuEntries: [
        DropdownMenuEntry(
          value: firstItemValue,
          label: firstItemLabel,
          style: ButtonStyle(
            textStyle: WidgetStatePropertyAll(AppTextStyles.bold20),
            foregroundColor: WidgetStatePropertyAll(colors.onPrimary),
          ),
        ),
        DropdownMenuEntry(
          value: secondItemValue,
          label: secondItemLabel,
          style: ButtonStyle(
            textStyle: WidgetStatePropertyAll(AppTextStyles.bold20),
            foregroundColor: WidgetStatePropertyAll(colors.onPrimary),
          ),
        ),
      ],
      onSelected: onSelected,
    );
  }
}
