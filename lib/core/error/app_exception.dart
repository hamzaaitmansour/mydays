// lib/core/error/app_exception.dart

abstract class AppException implements Exception {
  final String message;
  final String? title;
  const AppException({required this.message, this.title});

  @override
  String toString() => title != null ? '$title: $message' : message;
}

class ServerException extends AppException {
  final int? statusCode;
  const ServerException({required super.message, super.title, this.statusCode});
}

class NetworkException extends AppException {
  const NetworkException(
      {super.message = 'No internet connection.', super.title});
}

class UnauthorizedException extends AppException {
  const UnauthorizedException(
      {super.message = 'Session expired. Please log in again.', super.title});
}

class NotFoundException extends AppException {
  const NotFoundException({super.message = 'Resource not found.', super.title});
}

class UnknownException extends AppException {
  const UnknownException(
      {super.message = 'An unexpected error occurred.', super.title});
}
