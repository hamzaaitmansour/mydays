// lib/core/error/error_handler.dart

import 'package:dio/dio.dart';
import 'app_exception.dart';

class ErrorHandler {
  ErrorHandler._();

  static AppException handle(Object error) {
    if (error is AppException) return error;

    if (error is DioException) {
      return switch (error.type) {
        DioExceptionType.connectionTimeout ||
        DioExceptionType.receiveTimeout ||
        DioExceptionType.sendTimeout =>
          const NetworkException(message: 'Connection timed out.'),
        DioExceptionType.connectionError => const NetworkException(),
        DioExceptionType.badResponse => _handleResponse(error),
        _ => UnknownException(message: error.message ?? 'Network error.'),
      };
    }

    return UnknownException(message: error.toString());
  }

  static AppException _handleResponse(DioException e) {
    final code = e.response?.statusCode;
    final body = e.response?.data;
    final msg = body is Map
        ? (body['message'] ?? 'Server error.').toString()
        : 'Server error.';
    if (code == 401) return const UnauthorizedException();
    if (code == 404) return const NotFoundException();
    return ServerException(message: msg, statusCode: code);
  }

  static String mapToMessage(Object error) => handle(error).message;
}
