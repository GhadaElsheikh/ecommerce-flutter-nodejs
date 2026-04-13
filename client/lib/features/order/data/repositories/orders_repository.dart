import 'package:client/common/models/order_model.dart';
import 'package:client/core/network/api_error_handler.dart';
import 'package:client/core/network/api_result.dart';
import 'package:client/core/network/api_services.dart';

class OrdersRepository {
  final ApiService _apiService;

  OrdersRepository(this._apiService);

  Future<ApiResult<List<OrderModel>>> getOrders() async {
    try {
      final response = await _apiService.getOrders();
      return ApiResult.success(response);
    } catch (error) {
      return ApiResult.failure(ApiErrorHandler.handle(error));
    }
  }
}
