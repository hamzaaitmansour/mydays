// lib/core/di/injection.dart
//
// Single entry point for all dependency registration.
// Call setup() from main() before runApp().

import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';

import '../constants/api_constants.dart';
import '../network/dio_client.dart';
// Feature imports — add new features here

final getIt = GetIt.instance;

Future<void> setup() async {
  // ── Core ──────────────────────────────────────────────────────
  

}
