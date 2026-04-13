import 'package:client/core/theme/app_colors.dart';
import 'package:client/core/theme/text_styles.dart';
import 'package:flutter/material.dart';

void showAppSnack(
  BuildContext context,
  String message, {
  Color? backgroundColor,
  TextStyle? textStyle,
}) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text(
        message,
        style:
            textStyle ??
            TextStyles.bodyMedium.copyWith(
              color: AppColors.white,
            ),
      ),
      backgroundColor: backgroundColor ?? AppColors.error,
    ),
  );
}
