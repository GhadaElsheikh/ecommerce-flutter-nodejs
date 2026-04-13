import 'package:client/common/models/product_model.dart';
import 'package:client/core/network/api_error_handler.dart';
import 'package:client/core/network/api_result.dart';
import 'package:client/core/network/api_services.dart';

class WishlistRepository {
  final ApiService _apiService;
  WishlistRepository(this._apiService);

  Future<ApiResult<List<ProductModel>>> getWishlist() async {
    try {
      final result = await _apiService.getWishlist();
      return ApiResult.success(result.products);
    } catch (e) {
      return ApiResult.failure(ApiErrorHandler.handle(e));
    }
  }

  Future<ApiResult<void>> addToWishlist(String productId) async {
    try {
      await _apiService.addToWishlist(productId);
      return const ApiResult.success(null);
    } catch (e) {
      return ApiResult.failure(ApiErrorHandler.handle(e));
    }
  }

  Future<ApiResult<void>> removeFromWishlist(String productId) async {
    try {
      await _apiService.removeFromWishlist(productId);
      return const ApiResult.success(null);
    } catch (e) {
      return ApiResult.failure(ApiErrorHandler.handle(e));
    }
  }
}
