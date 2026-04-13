import 'package:client/common/models/product_model.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'wishlist_state.freezed.dart';

@freezed
class WishlistState with _$WishlistState {
  const factory WishlistState.initial() = _Initial;

  const factory WishlistState.loading() = _Loading;

  const factory WishlistState.success({
    required List<ProductModel> products,
  }) = _Success;

  const factory WishlistState.failure(String message) = _Failure;
}
