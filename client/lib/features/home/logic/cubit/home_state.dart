import 'package:client/common/models/category_model.dart';
import 'package:client/common/models/product_model.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'home_state.freezed.dart';

@freezed
class HomeState with _$HomeState {
  const factory HomeState.initial() = _Initial;

  const factory HomeState.loading() = _Loading;

  const factory HomeState.success({
    required List<CategoryModel> categories,
    required List<ProductModel> products,
  }) = _Success;

  const factory HomeState.failure(String message) = _Failure;
}
