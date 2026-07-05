import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../util/app_text_styles.dart';

class CategoryCard extends StatelessWidget {
  final String title;
  final String image;
  final bool? isLeft;
  final String id;
  final void Function()? onTap;
  const CategoryCard({
    super.key,
    required this.title,
    required this.id,
    required this.image,
    required this.isLeft,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return InkWell(
      onTap: onTap,
      child: Container(
        height: 200,
        clipBehavior: .antiAlias,
        decoration: BoxDecoration(
          color: colors.onPrimary,
          borderRadius: BorderRadius.circular(24),
        ),
        child: Stack(
          children: [
            Align(
              alignment: isLeft! ? .centerLeft : .centerRight,
              child: Image.asset(image, fit: .contain),
            ),
            Align(
              alignment: isLeft! ? .centerRight : .centerLeft,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  mainAxisAlignment: .spaceAround,
                  children: [
                    Text(
                      title,
                      style: AppTextStyles.medium28.copyWith(
                        color: colors.primary,
                      ),
                    ),
                    Container(
                      width: 169,
                      height: 54,
                      decoration: BoxDecoration(
                        color: colors.primary.withAlpha(100),
                        borderRadius: BorderRadius.circular(45),
                      ),
                      child: Stack(
                        alignment: .center,
                        children: [
                          Positioned(
                            left: 25,
                            child: Text(
                              "viewAll".tr(),
                              style: AppTextStyles.medium20.copyWith(
                                color: colors.onPrimary,
                              ),
                            ),
                          ),
                          Positioned(
                            right: 0,
                            child: Container(
                              decoration: BoxDecoration(
                                color: colors.primary,
                                borderRadius: BorderRadius.circular(45),
                              ),
                              child: Icon(
                                Icons.keyboard_arrow_right_outlined,
                                size: 50,
                                color: colors.onPrimary,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
