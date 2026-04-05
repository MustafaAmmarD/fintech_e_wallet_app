import 'package:dio/dio.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/network/api_client.dart';
import '../../../core/network/api_exception.dart';
import '../../../core/network/paginated_response.dart';
import 'models/transaction_model.dart';
import 'models/wallet_model.dart';

class WalletRepository {
  final ApiClient _apiClient;

  WalletRepository(this._apiClient);

  /// Fetch all wallets for the current user
  Future<List<WalletModel>> getWallets() async {
    try {
      final response = await _apiClient.dio.get(ApiConstants.wallets);
      
      final List<dynamic> data = response.data;
      return data.map((json) => WalletModel.fromJson(json)).toList();
    } on DioException catch (e) {
      if (e.type == DioExceptionType.connectionTimeout || 
          e.type == DioExceptionType.connectionError) {
        throw ApiException(message: 'تعذر الاتصال. تحقق من اتصالك بالإنترنت وخادم Render');
      }
      throw ApiException.fromResponse(e.response?.statusCode, e.response?.data);
    } catch (e) {
      throw ApiException(message: 'حدث خطأ أثناء جلب بيانات المحافظ: $e');
    }
  }

  /// Fetch recent transactions for a specific wallet (paginated)
  Future<PaginatedResponse<TransactionModel>> getTransactions(
    String walletId, {
    int page = 0,
    int size = 10,
    String? type,
    String? startDate,
    String? endDate,
  }) async {
    try {
      final queryParams = <String, dynamic>{
        'page': page,
        'size': size,
      };
      if (type != null) queryParams['type'] = type;
      if (startDate != null) queryParams['startDate'] = startDate;
      if (endDate != null) queryParams['endDate'] = endDate;

      final response = await _apiClient.dio.get(
        '${ApiConstants.wallets}/$walletId/transactions',
        queryParameters: queryParams,
      );
      
      return PaginatedResponse.fromJson(
        response.data,
        (json) => TransactionModel.fromJson(json),
      );
    } on DioException catch (e) {
      throw ApiException.fromResponse(e.response?.statusCode, e.response?.data);
    } catch (e) {
      throw ApiException(message: 'حدث خطأ أثناء جلب الحركات: $e');
    }
  }
}
