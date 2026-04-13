import 'package:client/core/network/api_error_handler.dart';
import 'package:client/core/network/api_result.dart';
import 'package:client/core/network/api_services.dart';
import 'package:client/core/utils/token_manager.dart';
import 'package:client/features/auth/data/models/auth_response_model.dart';
import 'package:client/features/auth/data/models/login_request_model.dart';
import 'package:client/features/auth/data/models/sign_up_request_model.dart';

class AuthRepository {
  final ApiService _apiService;

  AuthRepository(this._apiService);

  Future<ApiResult<AuthResponseModel>> login({
    required String email,
    required String password,
  }) async {
    try {
      final response = await _apiService.login(
        LoginRequestModel(
          email: email,
          password: password,
        ),
      );
      await TokenManager.saveTokens(
        accessToken: response.accessToken,
        refreshToken: response.refreshToken,
      );
      return ApiResult.success(response);
    } catch (error) {
      return ApiResult.failure(ApiErrorHandler.handle(error));
    }
  }

  Future<ApiResult<AuthResponseModel>> signUp({
    required String name,
    required String email,
    required String password,
  }) async {
    try {
      final response = await _apiService.signUp(
        SignUpRequestModel(
          name: name,
          email: email,
          password: password,
        ),
      );
      await TokenManager.saveTokens(
        accessToken: response.accessToken,
        refreshToken: response.refreshToken,
      );
      return ApiResult.success(response);
    } catch (error) {
      return ApiResult.failure(ApiErrorHandler.handle(error));
    }
  }
}
