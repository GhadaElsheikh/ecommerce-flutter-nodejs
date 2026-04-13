import 'package:client/common/models/order_model.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
part 'orders_state.freezed.dart';

@freezed
class OrdersState with _$OrdersState {
  const factory OrdersState.initial() = _Initial;
  const factory OrdersState.loading() = _Loading;
  const factory OrdersState.loaded(List<OrderModel> orders) = _Loaded;
  const factory OrdersState.failure(String message) = _Failure;
}
