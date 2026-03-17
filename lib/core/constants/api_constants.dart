// lib/core/constants/api_constants.dart

class ApiConstants {
  ApiConstants._();

  // Replace with your actual base URL (or load from .env)
  static const String baseUrl = 'https://jsonplaceholder.typicode.com';

  static const Duration connectTimeout = Duration(seconds: 20);
  static const Duration receiveTimeout = Duration(seconds: 20);
}
