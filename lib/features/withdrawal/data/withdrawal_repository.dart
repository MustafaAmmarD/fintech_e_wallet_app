import 'package:dio/dio.dart';
import '../../../core/network/api_client.dart';
import '../../../core/network/api_exception.dart';
import '../../../core/constants/app_constants.dart';
import 'withdrawal_request_model.dart';

class WithdrawalRepository {
  final ApiClient _apiClient;

  WithdrawalRepository(this._apiClient);

  Future<WithdrawalRequestModel> createWithdrawalRequest({
    required String walletId,
    required double amount,
    required String currency,
  }) async {
    try {
      final response = await _apiClient.dio.post(
        '${ApiConstants.baseUrl}/withdrawals/request',
        data: {
          'walletId': walletId,
          'amount': amount,
          'currency': currency,
        },
      );
      return WithdrawalRequestModel.fromJson(response.data);
    } on DioException catch (e) {
      throw ApiException.fromDioError(e);
    } catch (e) {
      throw ApiException(message: 'حدث خطأ أثناء إنشاء طلب السحب');
    }
  }

  Future<List<WithdrawalRequestModel>> getMyWithdrawalRequests() async {
    try {
      final response = await _apiClient.dio.get('${ApiConstants.baseUrl}/withdrawals/my-requests');
      final data = response.data;
      
      List<dynamic> content;
      if (data is Map && data.containsKey('content')) {
        content = data['content'] as List;
      } else if (data is List) {
        content = data;
      } else {
        content = [];
      }
      
      return content.map((json) => WithdrawalRequestModel.fromJson(json)).toList();
    } on DioException catch (e) {
      throw ApiException.fromDioError(e);
    } catch (e) {
      throw ApiException(message: 'حدث خطأ أثناء جلب طلبات السحب');
    }
  }

  Future<void> cancelWithdrawalRequest(String id) async {
    try {
      await _apiClient.dio.delete('${ApiConstants.baseUrl}/withdrawals/request/$id');
    } on DioException catch (e) {
      throw ApiException.fromDioError(e);
    } catch (e) {
      throw ApiException(message: 'حدث خطأ أثناء إلغاء طلب السحب');
    }
  }
}
