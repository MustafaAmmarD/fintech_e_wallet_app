import 'package:dio/dio.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/network/api_client.dart';
import '../../../core/network/api_exception.dart';
import 'bill_models.dart';

class BillRepository {
  final ApiClient _apiClient;

  BillRepository(this._apiClient);

  /// Fetch all available billers, optionally filtered by category
  Future<List<BillerModel>> getBillers({String? category}) async {
    try {
      final queryParams = category != null ? {'category': category} : null;
      final response = await _apiClient.dio.get(
        ApiConstants.billers,
        queryParameters: queryParams,
      );

      final List<dynamic> data = response.data;
      return data.map((json) => BillerModel.fromJson(json)).toList();
    } on DioException catch (e) {
      throw ApiException.fromResponse(e.response?.statusCode, e.response?.data);
    } catch (e) {
      throw ApiException(message: 'حدث خطأ أثناء جلب قائمة المفوترين: $e');
    }
  }

  /// Preview a bill payment before execution
  Future<BillPreviewResponse> previewBill(BillPaymentRequest request) async {
    try {
      final response = await _apiClient.dio.post(
        ApiConstants.billPreview,
        data: request.toJson(),
      );
      return BillPreviewResponse.fromJson(response.data);
    } on DioException catch (e) {
      throw ApiException.fromResponse(e.response?.statusCode, e.response?.data);
    } catch (e) {
      throw ApiException(message: 'حدث خطأ أثناء معاينة سداد الفاتورة: $e');
    }
  }

  /// Execute a bill payment
  Future<BillExecutionResult> executeBill({
    required BillPaymentRequest request,
    required String idempotencyKey,
  }) async {
    try {
      final response = await _apiClient.dio.post(
        ApiConstants.billExecute,
        data: request.toJson(),
        options: Options(
          headers: {'Idempotency-Key': idempotencyKey},
        ),
      );
      return BillExecutionResult.fromJson(response.data);
    } on DioException catch (e) {
      throw ApiException.fromResponse(e.response?.statusCode, e.response?.data);
    } catch (e) {
      throw ApiException(message: 'حدث خطأ أثناء سداد الفاتورة: $e');
    }
  }

  /// Fetch user's previous bill payments
  Future<List<BillExecutionResult>> getHistory() async {
    try {
      final response = await _apiClient.dio.get(ApiConstants.billHistory);
      final List<dynamic> data = response.data;
      return data.map((json) => BillExecutionResult.fromJson(json)).toList();
    } on DioException catch (e) {
      throw ApiException.fromResponse(e.response?.statusCode, e.response?.data);
    } catch (e) {
      throw ApiException(message: 'حدث خطأ أثناء جلب السجل: $e');
    }
  }
}
