import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:client/features/cart/data/models/cart_model.dart';

part 'cart_state.freezed.dart';

@freezed
class CartState with _$CartState {
  const factory CartState.initial() = _Initial;
  const factory CartState.loading() = _Loading;
  const factory CartState.loaded(CartModel cart) = _Loaded;
  const factory CartState.checkedOut() = _CheckedOut;
  const factory CartState.failure(String message) = _Failure;
}
