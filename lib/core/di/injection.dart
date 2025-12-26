import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get_it/get_it.dart';
import 'package:logger/logger.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

import '../network/api_client.dart';
import '../network/auth_interceptor.dart';
import '../network/error_interceptor.dart';
import '../storage/secure_storage_service.dart';

final getIt = GetIt.instance;

/// Setup all dependencies for the app
Future<void> setupDependencies() async {
  // ========================================
  // Core Services
  // ========================================

  // Logger
  getIt.registerLazySingleton<Logger>(
    () => Logger(
      printer: PrettyPrinter(
        methodCount: 0,
        errorMethodCount: 5,
        lineLength: 50,
        colors: true,
        printEmojis: true,
      ),
    ),
  );

  // Secure Storage
  getIt.registerLazySingleton<FlutterSecureStorage>(
    () => const FlutterSecureStorage(
      aOptions: AndroidOptions(
        encryptedSharedPreferences: true,
      ),
    ),
  );

  getIt.registerLazySingleton<SecureStorageService>(
    () => SecureStorageService(getIt<FlutterSecureStorage>()),
  );

  // ========================================
  // Network
  // ========================================

  // Dio
  getIt.registerLazySingleton<Dio>(() => _createDio());

  // API Client
  getIt.registerLazySingleton<ApiClient>(
    () => ApiClient(
      getIt<Dio>(),
      getIt<Logger>(),
    ),
  );

  // ========================================
  // Repositories (will be added in Phase 0)
  // ========================================

  // TODO: Register repositories here
  // Example:
  // getIt.registerLazySingleton<AuthRepository>(
  //   () => AuthRepositoryImpl(getIt<ApiClient>(), getIt<SecureStorageService>()),
  // );

  // ========================================
  // BLoCs (will be added in Phase 0)
  // ========================================

  // TODO: Register BLoCs here as factories (not singletons)
  // Example:
  // getIt.registerFactory<AuthBloc>(
  //   () => AuthBloc(getIt<AuthRepository>()),
  // );
}

/// Create and configure Dio instance
Dio _createDio() {
  final dio = Dio(
    BaseOptions(
      // TODO: Replace with your actual API base URL
      baseUrl: 'https://your-api-base-url.com/api/v1',
      connectTimeout: const Duration(seconds: 30),
      receiveTimeout: const Duration(seconds: 30),
      sendTimeout: const Duration(seconds: 30),
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      },
      validateStatus: (status) {
        // Accept all status codes to handle them in interceptors
        return status != null && status < 500;
      },
    ),
  );

  // Add interceptors
  dio.interceptors.addAll([
    // Auth Interceptor (adds JWT token to requests)
    AuthInterceptor(getIt<SecureStorageService>()),

    // Error Interceptor (logs and handles errors)
    ErrorInterceptor(getIt<Logger>()),

    // Pretty Logger (debug mode only)
    if (kDebugMode)
      PrettyDioLogger(
        requestHeader: true,
        requestBody: true,
        responseHeader: false,
        responseBody: true,
        error: true,
        compact: true,
        maxWidth: 90,
      ),
  ]);

  return dio;
}

/// Reset all dependencies (useful for testing or logout)
Future<void> resetDependencies() async {
  await getIt.reset();
}
