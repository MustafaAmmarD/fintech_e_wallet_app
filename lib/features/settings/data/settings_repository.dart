import 'package:dio/dio.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/network/api_client.dart';
import '../../../core/network/api_exception.dart';
import 'settings_models.dart';

class SettingsRepository {
  final ApiClient _apiClient;

  SettingsRepository(this._apiClient);

  /// GET /auth/me — Fetch the full user profile
  Future<UserProfileModel> getProfile() async {
    try {
      final response = await _apiClient.dio.get(ApiConstants.profile);
      return UserProfileModel.fromJson(response.data);
    } on DioException catch (e) {
      throw ApiException.fromResponse(e.response?.statusCode, e.response?.data);
    } catch (e) {
      throw ApiException(message: 'حدث خطأ أثناء جلب بيانات الحساب: $e');
    }
  }

  /// GET /limits — Fetch the transaction limits for the current user tier
  Future<List<TransactionLimitModel>> getLimits() async {
    try {
      final response = await _apiClient.dio.get(ApiConstants.limits);
      final List<dynamic> data = response.data;
      return data.map((json) => TransactionLimitModel.fromJson(json)).toList();
    } on DioException catch (e) {
      throw ApiException.fromResponse(e.response?.statusCode, e.response?.data);
    } catch (e) {
      throw ApiException(message: 'حدث خطأ أثناء جلب السقوف: $e');
    }
  }

  /// GET /privacy/settings — Fetch privacy settings
  Future<PrivacySettingsModel> getPrivacySettings() async {
    try {
      final response = await _apiClient.dio.get(ApiConstants.privacySettings);
      return PrivacySettingsModel.fromJson(response.data);
    } on DioException catch (e) {
      // 404 means no settings set yet — use defaults
      if (e.response?.statusCode == 404) return const PrivacySettingsModel(showFullName: true);
      throw ApiException.fromResponse(e.response?.statusCode, e.response?.data);
    } catch (e) {
      throw ApiException(message: 'حدث خطأ أثناء جلب إعدادات الخصوصية: $e');
    }
  }

  /// PATCH /privacy/settings — Toggle name visibility
  Future<void> updateNameVisibility({required bool showFullName}) async {
    try {
      await _apiClient.dio.patch(
        ApiConstants.privacySettings,
        data: {'showFullName': showFullName},
      );
    } on DioException catch (e) {
      throw ApiException.fromResponse(e.response?.statusCode, e.response?.data);
    } catch (e) {
      throw ApiException(message: 'حدث خطأ أثناء تحديث إعدادات الخصوصية: $e');
    }
  }

  /// POST /auth/change-password
  Future<void> changePassword({
    required String oldPassword,
    required String newPassword,
  }) async {
    try {
      await _apiClient.dio.post(
        ApiConstants.changePassword,
        data: {
          'oldPassword': oldPassword,
          'newPassword': newPassword,
        },
      );
    } on DioException catch (e) {
      throw ApiException.fromResponse(e.response?.statusCode, e.response?.data);
    } catch (e) {
      throw ApiException(message: 'حدث خطأ أثناء تغيير كلمة المرور: $e');
    }
  }
}
