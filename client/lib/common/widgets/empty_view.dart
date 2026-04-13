import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:client/core/theme/app_colors.dart';
import 'package:client/core/theme/text_styles.dart';
import 'package:client/core/helper/spacing.dart';

class EmptyView extends StatelessWidget {
  final IconData icon;
  final String title;
  final String? description;
  final Color iconColor;

  const EmptyView({
    super.key,
    required this.icon,
    required this.title,
    this.description,
    this.iconColor = AppColors.lightPink,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            icon,
            size: 80.r,
            color: iconColor,
          ),
          verticalSpace(8),
          Text(title, style: TextStyles.heading4),
          if (description != null) ...[
            verticalSpace(5),
            Text(
              description!,
              style: TextStyles.bodyLarge,
              textAlign: TextAlign.center,
            ),
          ],
        ],
      ),
    );
  }
}
