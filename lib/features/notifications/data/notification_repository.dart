import 'package:dio/dio.dart';

import '../../../core/network/api_client.dart';
import '../../../core/network/api_exception.dart';
import '../../../core/constants/app_constants.dart';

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
      throw ApiException.fromResponse(e.response?.statusCode, e.response?.data);
    } catch (e) {
      throw ApiException(message: 'تعذر جلب عدد الإشعارات: $e');
    }
  }
}
