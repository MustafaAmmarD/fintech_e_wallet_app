import 'package:dio/dio.dart';
import '../../../core/network/api_client.dart';
import '../../../core/network/api_exception.dart';
import '../../../core/constants/app_constants.dart';
import 'referral_models.dart';

class ReferralRepository {
  final ApiClient _apiClient;

  ReferralRepository(this._apiClient);

  Future<ReferralCodeModel> getMyReferralCode() async {
    try {
      final response = await _apiClient.dio.get('${ApiConstants.baseUrl}/referrals/my-code');
      return ReferralCodeModel.fromJson(response.data);
    } on DioException catch (e) {
      throw ApiException.fromDioError(e);
    } catch (e) {
      throw ApiException(message: 'حدث خطأ أثناء جلب رمز الدعوة');
    }
  }
}
