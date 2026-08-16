import 'package:dio/dio.dart';

import '../constants/app_constants.dart';
import '../storage/secure_storage_service.dart';

/// ============================================================
/// ApiClient — Dio HTTP Client Setup
/// ============================================================
/// Configures Dio with:
///   - Base URL pointing to the backend
///   - Timeouts (50s connect for Render cold-start)
///   - JWT interceptor (auto-attaches Authorization header)
///   - Token refresh interceptor (auto-refreshes expired tokens)
///
/// WHY: Instead of adding auth headers manually to every API
/// call, the interceptor does it automatically. If a 401 error
/// occurs, it refreshes the token and retries the request.
/// ============================================================

class ApiClient {
  late final Dio dio;
  final SecureStorageService _storage;

  ApiClient(this._storage) {
    dio = Dio(
      BaseOptions(
        baseUrl: ApiConstants.baseUrl,
        connectTimeout: ApiConstants.connectTimeout,
        receiveTimeout: ApiConstants.receiveTimeout,
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      ),
    );

    // Add the JWT interceptor
    dio.interceptors.add(_AuthInterceptor(_storage, dio));

    // Optional: Log API calls in the debug console during development
    // This helps diagnose exactly what the backend sends back
    dio.interceptors.add(LogInterceptor(
      request: true,
      requestHeader: true,
      requestBody: true,
      responseHeader: false,
      responseBody: true,
      error: true,
    ));
  }
}

/// ============================================================
/// _AuthInterceptor — JWT Token Management
/// ============================================================
/// This interceptor does 3 things:
///
/// 1. ON REQUEST:  Attaches "Authorization: Bearer <token>"
///                 to every request (except login/register)
///
/// 2. ON ERROR:    If we get a 401 (Unauthorized), it attempts
///                 to refresh the token using the refresh endpoint
///
/// 3. ON RETRY:    After refreshing, it retries the original
///                 request with the new token
/// ============================================================

class _AuthInterceptor extends Interceptor {
  final SecureStorageService _storage;
  final Dio _dio;

  _AuthInterceptor(this._storage, this._dio);

  /// Endpoints that DON'T need authentication
  static const _publicEndpoints = [ApiConstants.login, ApiConstants.register];

  @override
  void onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    // Skip auth for public endpoints (login, register)
    final isPublic = _publicEndpoints.any(
      (endpoint) => options.path.contains(endpoint),
    );

    if (!isPublic) {
      final token = await _storage.getAccessToken();
      if (token != null) {
        options.headers['Authorization'] = 'Bearer $token';
      }
    }

    // Always append the language wrapper for bilingual support globally
    final language = await _storage.getLanguage() ?? 'ar';
    options.headers['Accept-Language'] = language;

    handler.next(options);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) async {
    // If 401 Unauthorized, try to refresh the token
    if (err.response?.statusCode == 401) {
      try {
        final refreshToken = await _storage.getRefreshToken();
        if (refreshToken == null) {
          // No refresh token → user must login again
          await _storage.clearAll();
          return handler.next(err);
        }

        // Attempt to refresh the token
        final response = await Dio().post(
          '${ApiConstants.baseUrl}${ApiConstants.refreshToken}',
          data: {'refreshToken': refreshToken},
        );

        if (response.statusCode == 200) {
          // Save the new tokens
          final newAccessToken = response.data['accessToken'];
          final newRefreshToken = response.data['refreshToken'];

          await _storage.saveAccessToken(newAccessToken);
          if (newRefreshToken != null) {
            await _storage.saveRefreshToken(newRefreshToken);
          }

          // Retry the original request with the new token
          final retryOptions = err.requestOptions;
          retryOptions.headers['Authorization'] = 'Bearer $newAccessToken';

          final retryResponse = await _dio.fetch(retryOptions);
          return handler.resolve(retryResponse);
        }
      } catch (_) {
        // Refresh failed → clear storage, user must re-login
        await _storage.clearAll();
      }
    }

    handler.next(err);
  }
}
