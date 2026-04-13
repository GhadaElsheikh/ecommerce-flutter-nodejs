import 'package:client/common/models/product_model.dart';
import 'package:client/common/repositories/products_repository.dart';
import 'package:client/core/network/api_error_handler.dart';
import 'package:client/core/network/api_result.dart';
import 'package:client/core/network/api_services.dart';
import 'package:client/features/home/data/models/home_data_model.dart';

class HomeRepository {
  final ApiService _apiService;
  final ProductsRepository _productRepository;

  HomeRepository(this._apiService, this._productRepository);

  Future<ApiResult<HomeDataModel>> getHomeData() async {
    try {
      final categories = await _apiService.getCategories();
      final productsResult = await _productRepository.getProducts();

      List<ProductModel> products = [];
      productsResult.when(
        success: (data) => products = data,
        failure: (_) => products = [],
      );

      return ApiResult.success(
        HomeDataModel(
          categories: categories,
          products: products,
        ),
      );
    } catch (e) {
      return ApiResult.failure(ApiErrorHandler.handle(e));
    }
  }
}
