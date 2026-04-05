import 'package:dio/dio.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/network/api_client.dart';
import '../../../core/network/api_exception.dart';
import '../../../core/storage/secure_storage_service.dart';

/// ============================================================
/// AuthRepository — Authentication Data Layer
/// ============================================================
/// Handles all communication with the backend /auth endpoints.
///
/// WHY: The UI screen should never call Dio directly. It asks
/// the Repository to do the work. This makes the UI clean
/// and the API code reusable.
/// ============================================================

class AuthRepository {
  final ApiClient _apiClient;
  final SecureStorageService _storageService;

  AuthRepository({
    required ApiClient apiClient,
    required SecureStorageService storageService,
  }) : _apiClient = apiClient,
       _storageService = storageService;

  /// ── Login ──────────────────────────────────────────────
  /// Calls POST /auth/login
  /// Saves tokens and user data if successful.
  Future<void> login(String phoneNumber, String password) async {
    try {
      final formattedPhone = phoneNumber.startsWith('+') ? phoneNumber : '+967$phoneNumber';
      final deviceId = await _storageService.getOrCreateDeviceId();
      
      final response = await _apiClient.dio.post(
        ApiConstants.login,
        data: {
          'phoneNumber': formattedPhone, 
          'password': password,
          'deviceId': deviceId,
          'deviceName': 'Flutter App'
        },
      );

      final data = response.data;

      // Save tokens securely
      await _storageService.saveAccessToken(data['accessToken']);
      if (data['refreshToken'] != null) {
        await _storageService.saveRefreshToken(data['refreshToken']);
      }

      // Save basic user info if available in response
      // Assuming response structure has 'user' object: { id, fullName, phoneNumber }
      if (data['user'] != null) {
        final user = data['user'];
        if (user['id'] != null) {
          await _storageService.saveUserId(user['id'].toString());
        }
        if (user['fullName'] != null) {
          await _storageService.saveUserName(user['fullName']);
        }
        if (user['phoneNumber'] != null) {
          await _storageService.saveUserPhone(user['phoneNumber']);
        }
      }
    } on DioException catch (e) {
      if (e.type == DioExceptionType.connectionTimeout ||
          e.type == DioExceptionType.receiveTimeout ||
          e.type == DioExceptionType.sendTimeout) {
        throw ApiException.timeout();
      } else if (e.type == DioExceptionType.connectionError) {
        throw ApiException(
          message: 'تعذر الاتصال بالخادم. تأكد من تشغيل الخادم وعنوان الـ IP',
        );
      } else if (e.response != null) {
        throw ApiException.fromResponse(e.response?.statusCode, e.response?.data);
      } else {
        throw ApiException(message: 'خطأ في الشبكة: ${e.message}');
      }
    } catch (e) {
      throw ApiException(message: 'خطأ غير متوقع: $e');
    }
  }

  /// ── Register ───────────────────────────────────────────
  /// Calls POST /auth/register
  /// Register a new user with phone, password, full name, and optional KYC info.
  Future<void> register({
    required String phoneNumber,
    required String password,
    required String fullName,
    String? email,
    String? englishFullName,
    String? gender,
    String? dateOfBirth,
    String? idNumber,
    String? maritalStatus,
  }) async {
    try {
      final data = <String, dynamic>{
        'phoneNumber': phoneNumber.startsWith('+') ? phoneNumber : '+967$phoneNumber',
        'password': password,
        'fullName': fullName,
        'language': 'ar',
      };

      // Optional fields — only include if provided
      if (email != null && email.isNotEmpty) data['email'] = email;
      if (englishFullName != null && englishFullName.isNotEmpty) data['englishFullName'] = englishFullName;
      if (gender != null && gender.isNotEmpty) data['gender'] = gender;
      if (dateOfBirth != null && dateOfBirth.isNotEmpty) data['dateOfBirth'] = dateOfBirth;
      if (idNumber != null && idNumber.isNotEmpty) data['idNumber'] = idNumber;
      if (maritalStatus != null && maritalStatus.isNotEmpty) data['maritalStatus'] = maritalStatus;

      await _apiClient.dio.post(ApiConstants.register, data: data);
    } on DioException catch (e) {
      throw ApiException.fromResponse(e.response?.statusCode, e.response?.data);
    } catch (e) {
      throw ApiException(message: 'حدث خطأ غير متوقع أثناء إنشاء الحساب');
    }
  }

  /// ── Logout ──────────────────────────────────────────────
  /// Calls POST /auth/logout and clears local secure storage
  Future<void> logout() async {
    try {
      // Best effort to tell the server we're logging out
      // (Even if it fails (e.g., no internet), we still clear local storage)
      await _apiClient.dio.post(ApiConstants.logout);
    } catch (_) {
      // Ignore network errors on logout
    } finally {
      // Always clear local data so the user is logged out locally
      await _storageService.clearAll();
    }
  }

  /// ── Check Auth Status ───────────────────────────────────
  Future<bool> isLoggedIn() async {
    return await _storageService.isLoggedIn();
  }
}
