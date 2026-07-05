import 'package:flutter/material.dart';
import 'package:news/models/category_response.dart';
import 'package:news/util/app_text_styles.dart';

class CategoryTab extends StatelessWidget {
  final Category category;
  final bool isSelected;
  const CategoryTab({
    super.key,
    required this.category,
    required this.isSelected,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Text(
      category.name ?? "",
      style: isSelected
          ? AppTextStyles.bold16.copyWith(color: colors.onPrimary)
          : AppTextStyles.medium14.copyWith(color: colors.onPrimary),
    );
  }
}
