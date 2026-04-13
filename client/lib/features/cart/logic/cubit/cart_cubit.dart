import 'package:client/core/network/api_result.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:client/features/cart/data/repositories/cart_repository.dart';
import 'cart_state.dart';

class CartCubit extends Cubit<CartState> {
  final CartRepository _repo;

  CartCubit(this._repo) : super(const CartState.initial());

  Future<void> getCart() async {
    emit(const CartState.loading());
    final result = await _repo.getCart();
    result.when(
      success: (cart) => emit(CartState.loaded(cart)),
      failure: (error) =>
          emit(CartState.failure(error.message ?? 'Failed to load cart')),
    );
  }

  Future<void> addToCart(String productId, {int quantity = 1}) async {
    emit(const CartState.loading());
    final result = await _repo.addToCart(productId, quantity: quantity);
    result.when(
      success: (cart) => emit(CartState.loaded(cart)),
      failure: (error) =>
          emit(CartState.failure(error.message ?? 'Failed to add to cart')),
    );
  }

  Future<void> updateCartItem(String itemId, int quantity) async {
    emit(const CartState.loading());
    final result = await _repo.updateCartItem(itemId, quantity);
    result.when(
      success: (cart) => emit(CartState.loaded(cart)),
      failure: (error) => emit(
        CartState.failure(error.message ?? 'Failed to update cart item'),
      ),
    );
  }

  Future<void> removeCartItem(String itemId) async {
    emit(const CartState.loading());
    final result = await _repo.removeCartItem(itemId);
    result.when(
      success: (cart) => emit(CartState.loaded(cart)),
      failure: (error) => emit(
        CartState.failure(error.message ?? 'Failed to remove cart item'),
      ),
    );
  }

  Future<void> clearCart() async {
    emit(const CartState.loading());
    final result = await _repo.clearCart();
    result.when(
      success: (_) => emit(const CartState.initial()),
      failure: (error) =>
          emit(CartState.failure(error.message ?? 'Failed to clear cart')),
    );
  }

  Future<void> placeOrder() async {
    emit(const CartState.loading());
    final result = await _repo.placeOrder();
    result.when(
      success: (_) => emit(const CartState.checkedOut()),
      failure: (error) =>
          emit(CartState.failure(error.message ?? 'Failed to place order')),
    );
  }
}
