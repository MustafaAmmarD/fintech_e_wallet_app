import 'package:dio/dio.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/network/api_client.dart';
import '../../../core/network/api_exception.dart';
import 'kyc_models.dart';

class KycRepository {
  final ApiClient _apiClient;

  KycRepository(this._apiClient);

  /// Fetch the current KYC verification status
  Future<KycStatusModel> getKycStatus() async {
    try {
      final response = await _apiClient.dio.get(ApiConstants.kycStatus);
      return KycStatusModel.fromJson(response.data);
    } on DioException catch (e) {
      if (e.response?.statusCode == 404) {
        // Many backends return 404 if no KYC record exists for user
        return KycStatusModel(status: KycStatus.notUploaded);
      }
      throw ApiException.fromResponse(e.response?.statusCode, e.response?.data);
    } catch (e) {
      throw ApiException(message: 'حدث خطأ أثناء جلب حالة التحقق من الهوية: $e');
    }
  }

  /// Upload the 3 required KYC photos
  Future<void> uploadKycDocuments({
    required String idFrontPath,
    required String idBackPath,
    required String selfiePath,
  }) async {
    try {
      final formData = FormData.fromMap({
        'idFront': await MultipartFile.fromFile(idFrontPath, filename: 'id_front.jpg'),
        'idBack':  await MultipartFile.fromFile(idBackPath,  filename: 'id_back.jpg'),
        'selfie':  await MultipartFile.fromFile(selfiePath,  filename: 'selfie.jpg'),
      });

      await _apiClient.dio.post(
        ApiConstants.kycUpload,
        data: formData,
      );
    } on DioException catch (e) {
      throw ApiException.fromResponse(e.response?.statusCode, e.response?.data);
    } catch (e) {
      throw ApiException(message: 'حدث خطأ أثناء رفع المستندات: $e');
    }
  }
}
