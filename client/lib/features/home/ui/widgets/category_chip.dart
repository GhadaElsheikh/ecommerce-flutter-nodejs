import 'package:client/common/models/category_model.dart';
import 'package:client/core/helper/spacing.dart';
import 'package:client/core/router/app_routes.dart';
import 'package:client/core/theme/app_colors.dart';
import 'package:client/core/theme/text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CategoryChip extends StatelessWidget {
  final CategoryModel category;
  const CategoryChip({
    super.key,
    required this.category,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(
          context,
          AppRoutes.categoryProducts,
          arguments: category,
        );
      },
      child: Column(
        children: [
          Container(
            width: 80.w,
            height: 80.h,
            decoration: BoxDecoration(
              color: AppColors.lightPink,
              borderRadius: BorderRadius.circular(16.r),
            ),
            clipBehavior: Clip.hardEdge,
            child: category.image != null
                ? Image.network(
                    category.image!,
                    fit: BoxFit.cover,
                  )
                : Icon(
                    Icons.category,
                    size: 28.r,
                  ),
          ),
          verticalSpace(6),
          Text(
            category.name,
            style: TextStyles.bodySmall,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}
