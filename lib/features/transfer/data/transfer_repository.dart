import 'package:dio/dio.dart';
import 'package:uuid/uuid.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/network/api_client.dart';
import '../../../core/network/api_exception.dart';
import 'transfer_models.dart';

class TransferRepository {
  final ApiClient _apiClient;
  final Uuid _uuid = const Uuid();

  TransferRepository(this._apiClient);

  /// Preview a transfer — shows fee breakdown, does NOT move money
  Future<TransferPreviewResponse> previewTransfer(TransferPreviewRequest request) async {
    try {
      final response = await _apiClient.dio.post(
        ApiConstants.transferPreview,
        data: request.toJson(),
      );
      return TransferPreviewResponse.fromJson(response.data);
    } on DioException catch (e) {
      throw ApiException.fromDioError(e);
    } catch (e) {
      throw ApiException(message: 'خطأ أثناء معاينة التحويل: $e');
    }
  }

  /// Execute a confirmed transfer — actually moves money
  /// Uses Idempotency-Key header to prevent duplicates
  Future<TransferResult> executeTransfer(TransferPreviewRequest request) async {
    try {
      final idempotencyKey = _uuid.v4();
      final response = await _apiClient.dio.post(
        ApiConstants.transferExecute,
        data: request.toJson(),
        options: Options(
          headers: {'Idempotency-Key': idempotencyKey},
        ),
      );
      return TransferResult.fromJson(response.data);
    } on DioException catch (e) {
      throw ApiException.fromDioError(e);
    } catch (e) {
      throw ApiException(message: 'خطأ أثناء تنفيذ التحويل: $e');
    }
  }

  /// Receive a pending transfer
  Future<void> receiveTransfer(ReceiveTransferRequest request) async {
    try {
      final idempotencyKey = _uuid.v4();
      await _apiClient.dio.post(
        ApiConstants.transferReceive,
        data: request.toJson(),
        options: Options(
          headers: {'Idempotency-Key': idempotencyKey},
        ),
      );
    } on DioException catch (e) {
      throw ApiException.fromDioError(e);
    } catch (e) {
      throw ApiException(message: 'خطأ أثناء استلام التحويل: $e');
    }
  }

  /// Cancel a pending transfer
  Future<void> cancelTransfer(CancelTransferRequest request) async {
    try {
      final idempotencyKey = _uuid.v4();
      await _apiClient.dio.post(
        ApiConstants.transferCancel,
        data: request.toJson(),
        options: Options(
          headers: {'Idempotency-Key': idempotencyKey},
        ),
      );
    } on DioException catch (e) {
      throw ApiException.fromDioError(e);
    } catch (e) {
      throw ApiException(message: 'خطأ أثناء إلغاء التحويل: $e');
    }
  }
}
