import 'package:client/common/models/category_model.dart';
import 'package:client/core/helper/spacing.dart';
import 'package:client/core/router/app_routes.dart';
import 'package:client/core/theme/app_colors.dart';
import 'package:client/core/theme/text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CategoriesScreen extends StatelessWidget {
  final List<CategoryModel> categories;

  const CategoriesScreen({
    super.key,
    required this.categories,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('All Categories'),
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back_ios_rounded,
            color: AppColors.white,
            size: 21.r,
          ),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: CategoriesList(categories: categories),
    );
  }
}

class CategoriesList extends StatelessWidget {
  final List<CategoryModel> categories;

  const CategoriesList({super.key, required this.categories});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: EdgeInsets.all(16.r),
      itemCount: categories.length,
      separatorBuilder: (_, _) => verticalSpace(12),
      itemBuilder: (context, index) {
        return CategoryListItem(category: categories[index]);
      },
    );
  }
}

class CategoryListItem extends StatelessWidget {
  final CategoryModel category;

  const CategoryListItem({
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
      child: Card(
        elevation: 1,
        color: AppColors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16.r),
        ),
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Row(
            children: [
              CategoryImage(category: category),
              SizedBox(width: 14.w),
              Expanded(
                child: CategoryInfo(category: category),
              ),
              SizedBox(width: 8.w),
              Icon(
                Icons.arrow_forward_ios_rounded,
                size: 14.r,
                color: AppColors.black,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class CategoryImage extends StatelessWidget {
  final CategoryModel category;

  const CategoryImage({super.key, required this.category});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 70.w,
      height: 70.h,
      decoration: BoxDecoration(
        color: AppColors.lightPink,
        borderRadius: BorderRadius.circular(14.r),
      ),
      child: category.image != null
          ? Image.network(
              category.image!,
              fit: BoxFit.cover,
            )
          : Icon(
              Icons.category_rounded,
              color: AppColors.primary,
              size: 30.r,
            ),
    );
  }
}

class CategoryInfo extends StatelessWidget {
  final CategoryModel category;

  const CategoryInfo({super.key, required this.category});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          category.name,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyles.heading6,
        ),
        SizedBox(height: 4.h),
        Text(
          category.description,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: TextStyles.bodySmall,
        ),
      ],
    );
  }
}
