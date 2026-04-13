import 'package:client/core/network/api_constants.dart';
import 'package:client/core/utils/token_manager.dart';
import 'package:dio/dio.dart';

class AuthInterceptor extends Interceptor {
  final Dio _dio;

  AuthInterceptor(this._dio);

  @override
  void onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final accessToken = await TokenManager.getAccessToken();
    if (accessToken != null) {
      options.headers['Authorization'] = 'Bearer $accessToken';
    }
    handler.next(options);
  }

  @override
  void onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    if (err.response?.statusCode != 401) {
      return handler.next(err);
    }
    try {
      final newAccessToken = await _refreshToken();
      if (newAccessToken == null) {
        return handler.next(err);
      }

      final retryResponse = await _retry(
        err.requestOptions,
        newAccessToken,
      );

      handler.resolve(retryResponse);
    } catch (_) {
      await TokenManager.clearTokens();
      handler.next(err);
    }
  }

  Future<String?> _refreshToken() async {
    final refreshToken = await TokenManager.getRefreshToken();
    if (refreshToken == null) return null;

    final response = await _dio.post(
      ApiConstants.refreshToken,
      data: {'refreshToken': refreshToken},
    );

    final newAccessToken = response.data['data']['accessToken'] as String?;
    final newRefreshToken = response.data['data']['refreshToken'] as String?;

    if (newAccessToken == null || newRefreshToken == null) return null;

    await TokenManager.saveTokens(
      accessToken: newAccessToken,
      refreshToken: newRefreshToken,
    );

    return newAccessToken;
  }

  Future<Response> _retry(
    RequestOptions requestOptions,
    String accessToken,
  ) async {
    return _dio.request(
      requestOptions.path,
      data: requestOptions.data,
      queryParameters: requestOptions.queryParameters,
      options: Options(
        method: requestOptions.method,
        headers: {
          ...requestOptions.headers,
          'Authorization': 'Bearer $accessToken',
        },
      ),
    );
  }
}
