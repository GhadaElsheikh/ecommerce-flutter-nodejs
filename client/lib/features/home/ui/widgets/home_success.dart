import 'package:client/common/models/category_model.dart';
import 'package:client/common/models/product_model.dart';
import 'package:client/common/widgets/products_grid.dart';
import 'package:client/core/helper/spacing.dart';
import 'package:client/core/router/app_routes.dart';
import 'package:client/core/theme/app_colors.dart';
import 'package:client/core/theme/text_styles.dart';
import 'package:client/features/home/logic/cubit/home_cubit.dart';
import 'package:client/features/home/ui/widgets/category_chip.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HomeSuccess extends StatelessWidget {
  final List<CategoryModel> categories;
  final List<ProductModel> products;

  const HomeSuccess({
    super.key,
    required this.categories,
    required this.products,
  });

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      color: AppColors.primary,
      onRefresh: () => context.read<HomeCubit>().loadHome(),
      child: ListView(
        children: [
          const SearchBox(),
          HomeSections(
            categories: categories,
            products: products,
          ),
        ],
      ),
    );
  }
}

class HomeSections extends StatelessWidget {
  final List<CategoryModel> categories;
  final List<ProductModel> products;

  const HomeSections({
    super.key,
    required this.categories,
    required this.products,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.r, vertical: 12.r),
      child: Column(
        children: [
          CategoriesSection(categories: categories),
          verticalSpace(5),
          ProductsSection(products: products),
        ],
      ),
    );
  }
}

class CategoriesSection extends StatelessWidget {
  final List<CategoryModel> categories;

  const CategoriesSection({super.key, required this.categories});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('Categories', style: TextStyles.heading4),
            GestureDetector(
              onTap: () => Navigator.pushNamed(
                context,
                AppRoutes.categories,
                arguments: categories,
              ),
              child: Text(
                'See All',
                style: TextStyles.bodyMedium.copyWith(
                  color: AppColors.primary,
                ),
              ),
            ),
          ],
        ),
        verticalSpace(12),
        SizedBox(
          height: 110.h,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: categories.take(4).length,
            separatorBuilder: (_, _) => horizontalSpace(12),
            itemBuilder: (context, i) => CategoryChip(
              category: categories[i],
            ),
          ),
        ),
      ],
    );
  }
}

class ProductsSection extends StatelessWidget {
  final List<ProductModel> products;

  const ProductsSection({super.key, required this.products});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Browse Our Products',
          style: TextStyles.heading4,
        ),
        verticalSpace(12),
        ProductsGrid(
          products: products,
          physics: const NeverScrollableScrollPhysics(),
        ),
      ],
    );
  }
}

class SearchBox extends StatelessWidget {
  const SearchBox({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.primary,
      width: double.infinity,
      height: 90.h,
      child: Center(
        child: GestureDetector(
          onTap: () => Navigator.pushNamed(context, AppRoutes.search),
          child: Container(
            width: 360.w,
            height: 50.h,
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(12.r),
            ),
            child: Row(
              children: [
                horizontalSpace(15),
                const Icon(
                  Icons.search,
                  color: AppColors.primary,
                ),
                horizontalSpace(115),
                Text(
                  'Search',
                  style: TextStyles.heading6.copyWith(
                    color: AppColors.primary,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
