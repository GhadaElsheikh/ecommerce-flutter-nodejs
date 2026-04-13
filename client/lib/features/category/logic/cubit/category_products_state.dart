import 'package:client/common/models/product_model.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'category_products_state.freezed.dart';

@freezed
class CategoryProductsState with _$CategoryProductsState {
  const factory CategoryProductsState.initial() = _Initial;

  const factory CategoryProductsState.loading() = _Loading;

  const factory CategoryProductsState.success({
    required List<ProductModel> products,
  }) = _Success;

  const factory CategoryProductsState.failure(
    String message,
  ) = _Failure;
}
