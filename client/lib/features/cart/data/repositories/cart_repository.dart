import 'package:client/common/models/order_model.dart';
import 'package:client/core/network/api_error_handler.dart';
import 'package:client/core/network/api_result.dart';
import 'package:client/core/network/api_services.dart';
import 'package:client/features/cart/data/models/cart_model.dart';
import 'package:client/features/cart/data/models/cart_request_models.dart';

class CartRepository {
  final ApiService _apiService;

  CartRepository(this._apiService);

  Future<ApiResult<CartModel>> getCart() async {
    try {
      return ApiResult.success(await _apiService.getCart());
    } catch (e) {
      return ApiResult.failure(ApiErrorHandler.handle(e));
    }
  }

  Future<ApiResult<CartModel>> addToCart(
    String productId, {
    int quantity = 1,
  }) async {
    try {
      return ApiResult.success(
        await _apiService.addToCart(
          AddToCartRequest(productId: productId, quantity: quantity),
        ),
      );
    } catch (e) {
      return ApiResult.failure(ApiErrorHandler.handle(e));
    }
  }

  Future<ApiResult<CartModel>> updateCartItem(
    String itemId,
    int quantity,
  ) async {
    try {
      return ApiResult.success(
        await _apiService.updateCartItem(
          itemId,
          UpdateCartItemRequest(quantity: quantity),
        ),
      );
    } catch (e) {
      return ApiResult.failure(ApiErrorHandler.handle(e));
    }
  }

  Future<ApiResult<CartModel>> removeCartItem(String itemId) async {
    try {
      return ApiResult.success(await _apiService.removeCartItem(itemId));
    } catch (e) {
      return ApiResult.failure(ApiErrorHandler.handle(e));
    }
  }

  Future<ApiResult<void>> clearCart() async {
    try {
      return ApiResult.success(await _apiService.clearCart());
    } catch (e) {
      return ApiResult.failure(ApiErrorHandler.handle(e));
    }
  }

  Future<ApiResult<OrderModel>> placeOrder() async {
    try {
      return ApiResult.success(await _apiService.placeOrder());
    } catch (e) {
      return ApiResult.failure(ApiErrorHandler.handle(e));
    }
  }
}
