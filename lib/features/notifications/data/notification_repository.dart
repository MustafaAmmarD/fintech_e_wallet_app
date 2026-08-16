import 'package:dio/dio.dart';

import '../../../core/network/api_client.dart';
import '../../../core/network/api_exception.dart';
import '../../../core/constants/app_constants.dart';
import 'notification_models.dart';

class NotificationRepository {
  final ApiClient _apiClient;

  NotificationRepository(this._apiClient);

  /// Fetch the number of unread notifications for the current user
  Future<int> getUnreadCount() async {
    try {
      final response = await _apiClient.dio.get('${ApiConstants.notifications}/unread-count');
      
      // The backend returns an integer count, e.g., {'count': 3} or just the raw number
      if (response.data is Map<String, dynamic> && response.data['count'] != null) {
        return response.data['count'] as int;
      }
      if (response.data is int) {
        return response.data as int;
      }
      return 0; // Default if format is unexpected
    } on DioException catch (e) {
      throw ApiException.fromDioError(e);
    } catch (e) {
      throw ApiException(message: 'تعذر جلب عدد الإشعارات: $e');
    }
  }

  /// Fetch list of notifications
  Future<List<NotificationModel>> getNotifications({int limit = 20}) async {
    try {
      final response = await _apiClient.dio.get(
        ApiConstants.notifications,
        queryParameters: {'limit': limit},
      );
      
      if (response.data is List) {
        return (response.data as List)
            .map((json) => NotificationModel.fromJson(json))
            .toList();
      }
      return [];
    } on DioException catch (e) {
      throw ApiException.fromDioError(e);
    } catch (e) {
      throw ApiException(message: 'حدث خطأ أثناء جلب الإشعارات');
    }
  }

  /// Mark a specific notification as read
  Future<void> markAsRead(String id) async {
    try {
      await _apiClient.dio.patch('${ApiConstants.notifications}/$id/read');
    } on DioException catch (e) {
      throw ApiException.fromDioError(e);
    } catch (e) {
      throw ApiException(message: 'حدث خطأ أثناء تحديث حالة الإشعار');
    }
  }

  /// Mark all notifications as read
  Future<void> markAllAsRead() async {
    try {
      await _apiClient.dio.post('${ApiConstants.notifications}/mark-all-read');
    } on DioException catch (e) {
      throw ApiException.fromDioError(e);
    } catch (e) {
      throw ApiException(message: 'حدث خطأ أثناء تحديث حالة الإشعارات');
    }
  }
}
