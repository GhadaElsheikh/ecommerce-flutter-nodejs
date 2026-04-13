import 'package:client/core/network/api_result.dart';
import 'package:client/features/order/data/repositories/orders_repository.dart';
import 'package:client/features/order/logic/cubit/orders_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class OrdersCubit extends Cubit<OrdersState> {
  final OrdersRepository _repository;

  OrdersCubit(this._repository) : super(const OrdersState.initial());

  Future<void> getOrders() async {
    emit(const OrdersState.loading());
    final result = await _repository.getOrders();
    result.when(
      success: (orders) => emit(OrdersState.loaded(orders)),
      failure: (error) =>
          emit(OrdersState.failure(error.message ?? 'Failed to load orders')),
    );
  }
}
