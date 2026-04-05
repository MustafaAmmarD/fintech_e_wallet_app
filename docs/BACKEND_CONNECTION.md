# Backend Connection Architecture (Render.com)

This document explains how the Flutter app connects to the Spring Boot backend hosted on Render.com (`https://fintech-e-wallet.onrender.com`).

## 1. Base URL and Constants
All API endpoints and configuration are centralized in `lib/core/constants/app_constants.dart`.

```dart
class ApiConstants {
  /// Base URL for the Spring Boot backend
  /// Hosted on Render.com free tier (may spin down after 15 min idle)
  static const String baseUrl = 'https://fintech-e-wallet.onrender.com';
  
  /// Connection timeout (50s because Render cold-starts take ~30-50s)
  static const Duration connectTimeout = Duration(seconds: 50);
  
  /// Receive timeout
  static const Duration receiveTimeout = Duration(seconds: 30);
  ...
}
```
**Why a 50s timeout?** 
Since the backend is on Render's free tier, it spins down after 15 minutes of inactivity. When it "cold starts," the first request can take up to 30-50 seconds to respond. A standard 10s timeout would fail.

## 2. Dio Client Configuration
The app uses the `dio` package for all HTTP requests, configured centrally in `lib/core/network/api_client.dart`.

```dart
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
```
No individual API call needs to define the base URL. They just call `_apiClient.dio.post(ApiConstants.login, ...)` and Dio automatically builds the full URL: `https://fintech-e-wallet.onrender.com/auth/login`.

## 3. JWT Authentication Interceptor
To avoid manually adding `Authorization: Bearer <token>` to every request, we use `_AuthInterceptor` inside `api_client.dart`.

### How it works:
1. **On Request:** The interceptor reads the `accessToken` from secure storage (`flutter_secure_storage`). If it exists (and the endpoint isn't `/auth/login` or `/auth/register`), it injects the header.
2. **On Error (Token Expiry):** If the backend returns `401 Unauthorized`, the interceptor catches it.
3. **Auto-Refresh:** It automatically reads the `refreshToken`, sends a request to `POST /auth/refresh`, gets new tokens, saves them, and then **silently retries the original failed request.**

## 4. Repositories
The UI **never** talks to the API directly. Features have `Repository` classes (e.g., `lib/features/auth/data/auth_repository.dart`) that handle the Dio calls and map the JSON responses to Dart models, throwing custom `ApiException` objects on failure.

## 5. Security Summary
- Passwords and sensitive data are sent in the body via HTTPS.
- Tokens (Access and Refresh) are stored locally in the OS-level encrypted keystore (Keychain for iOS, EncryptedSharedPreferences for Android) using the `flutter_secure_storage` package.
