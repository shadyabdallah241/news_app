import 'package:flutter/material.dart';
import 'package:news/util/app_text_styles.dart';

class MainErrorWidget extends StatelessWidget {
  final String buttonText;
  final String errorMessage;
  final void Function()? onPressed;
  const MainErrorWidget({
    super.key,
    required this.buttonText,
    required this.errorMessage,
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Column(
      children: [
        Text(
          errorMessage,
          style: AppTextStyles.bold16.copyWith(color: colors.onError),
        ),
        ElevatedButton(
          onPressed: onPressed,
          child: Text(buttonText, style: AppTextStyles.bold16),
        ),
      ],
    );
  }
}
