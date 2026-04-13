import 'dart:developer';

import 'package:client/core/network/api_error.dart';
import 'package:dio/dio.dart';

class ApiErrorHandler {
  ApiErrorHandler._();

  static ApiError handle(dynamic error) {
    log('Handling API error: $error');
    if (error is DioException) {
      switch (error.type) {
        case DioExceptionType.connectionError:
          return const ApiError(message: 'No internet connection');

        case DioExceptionType.connectionTimeout:
          return const ApiError(
            message: 'Connection timed out. Please try again',
          );

        case DioExceptionType.receiveTimeout:
          return const ApiError(message: 'Server took too long to respond');

        case DioExceptionType.sendTimeout:
          return const ApiError(message: 'Request is taking too long to send');

        case DioExceptionType.badResponse:
          return _handleBadResponse(error.response);

        case DioExceptionType.cancel:
          return const ApiError(message: 'Request was cancelled');

        case DioExceptionType.badCertificate:
          return const ApiError(message: 'SSL certificate error');

        case DioExceptionType.unknown:
          return const ApiError(message: 'An unexpected error occurred');
      }
    }
    return const ApiError(message: 'Something went wrong');
  }

  static ApiError _handleBadResponse(Response? response) {
    if (response == null) {
      return const ApiError(message: 'No response from server');
    }

    final statusCode = response.statusCode;
    final data = response.data;

    if (data is Map<String, dynamic>) {
      final message = data['message'] as String?;
      final errors = _parseErrors(data['errors']);

      switch (statusCode) {
        case 400:
          return ApiError(
            statusCode: statusCode,
            message: message ?? 'Bad request',
            errors: errors,
          );
        case 401:
          return ApiError(
            statusCode: statusCode,
            message: message ?? 'Unauthorized. Please sign in again',
          );
        case 403:
          return ApiError(
            statusCode: statusCode,
            message: message ?? 'You don\'t have permission to do this',
          );
        case 404:
          return ApiError(
            statusCode: statusCode,
            message: message ?? 'Resource not found',
          );
        case 409:
          return ApiError(
            statusCode: statusCode,
            message: message ?? 'Conflict. This resource already exists',
          );
        case 422:
          return ApiError(
            statusCode: statusCode,
            message: message ?? 'Validation failed',
            errors: errors,
          );
        case 429:
          return ApiError(
            statusCode: statusCode,
            message: message ?? 'Too many requests. Please slow down',
          );
        case 500:
          return ApiError(
            statusCode: statusCode,
            message: message ?? 'Internal server error',
          );
        case 503:
          return ApiError(
            statusCode: statusCode,
            message: message ?? 'Service unavailable. Try again later',
          );
        default:
          return ApiError(
            statusCode: statusCode,
            message: message ?? 'Unexpected error ($statusCode)',
          );
      }
    }

    return ApiError(
      statusCode: statusCode,
      message: 'Server error ($statusCode)',
    );
  }

  static Map<String, List<String>>? _parseErrors(dynamic raw) {
    if (raw == null || raw is! Map) return null;

    return raw.map((key, value) {
      if (value is List) {
        return MapEntry(
          key.toString(),
          value.map((e) => e.toString()).toList(),
        );
      }
      if (value is String) {
        return MapEntry(key.toString(), [value]);
      }
      return MapEntry(key.toString(), [value.toString()]);
    });
  }
}
