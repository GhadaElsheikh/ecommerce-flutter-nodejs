import 'package:client/common/repositories/products_repository.dart';
import 'package:client/core/network/api_result.dart';
import 'package:client/features/category/logic/cubit/category_products_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CategoryProductsCubit extends Cubit<CategoryProductsState> {
  final ProductsRepository repository;

  CategoryProductsCubit(this.repository)
    : super(const CategoryProductsState.initial());

  Future<void> loadCategoryProducts(String categoryId) async {
    emit(const CategoryProductsState.loading());

    final result = await repository.getProducts(categoryId: categoryId);

    result.when(
      success: (products) {
        emit(CategoryProductsState.success(products: products));
      },
      failure: (error) {
        emit(
          CategoryProductsState.failure(
            error.message ?? 'Failed to load',
          ),
        );
      },
    );
  }
}
