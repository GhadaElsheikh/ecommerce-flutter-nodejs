import 'package:client/common/models/category_model.dart';
import 'package:client/common/widgets/failure_view.dart';
import 'package:client/common/widgets/loading.dart';
import 'package:client/common/widgets/products_grid.dart';
import 'package:client/core/theme/app_colors.dart';
import 'package:client/features/category/logic/cubit/category_products_cubit.dart';
import 'package:client/features/category/logic/cubit/category_products_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CategoryProductsScreen extends StatefulWidget {
  final CategoryModel category;

  const CategoryProductsScreen({super.key, required this.category});

  @override
  State<CategoryProductsScreen> createState() => _CategoryProductsScreenState();
}

class _CategoryProductsScreenState extends State<CategoryProductsScreen> {
  @override
  void initState() {
    super.initState();
    context.read<CategoryProductsCubit>().loadCategoryProducts(
      widget.category.id,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.category.name),
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back_ios_rounded,
            color: AppColors.white,
            size: 21.r,
          ),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: BlocBuilder<CategoryProductsCubit, CategoryProductsState>(
        builder: (context, state) {
          return state.when(
            initial: () => const SizedBox(),
            loading: () => const Center(
              child: Loading(),
            ),
            success: (products) => Padding(
              padding: EdgeInsets.all(16.r),
              child: ProductsGrid(products: products),
            ),
            failure: (message) => FailureView(message: message),
          );
        },
      ),
    );
  }
}
