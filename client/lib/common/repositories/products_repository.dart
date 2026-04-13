import 'package:client/common/models/product_model.dart';
import 'package:client/core/network/api_error_handler.dart';
import 'package:client/core/network/api_result.dart';
import 'package:client/core/network/api_services.dart';

class ProductsRepository {
  final ApiService _apiService;
  ProductsRepository(this._apiService);

  Future<ApiResult<List<ProductModel>>> getProducts({
    String? categoryId,
    String? search,
  }) async {
    try {
      final result = await _apiService.getProducts(
        categoryId: categoryId,
        search: search,
      );
      return ApiResult.success(result);
    } catch (e) {
      return ApiResult.failure(ApiErrorHandler.handle(e));
    }
  }
}
