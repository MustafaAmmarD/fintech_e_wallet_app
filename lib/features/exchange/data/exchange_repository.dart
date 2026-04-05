import 'package:dio/dio.dart';
import 'package:uuid/uuid.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/network/api_client.dart';
import '../../../core/network/api_exception.dart';
import 'exchange_models.dart';

class ExchangeRepository {
  final ApiClient _apiClient;
  final Uuid _uuid = const Uuid();

  ExchangeRepository(this._apiClient);

  /// Fetch available exchange rates (e.g. YER to USD)
  Future<List<ExchangeRateModel>> getRates() async {
    try {
      final response = await _apiClient.dio.get(ApiConstants.exchangeRates);
      final List<dynamic> data = response.data;
      return data.map((e) => ExchangeRateModel.fromJson(e)).toList();
    } on DioException catch (e) {
      throw ApiException.fromResponse(e.response?.statusCode, e.response?.data);
    } catch (e) {
      throw ApiException(message: 'خطأ أثناء جلب أسعار الصرف: $e');
    }
  }

  /// Request a quote for a specific exchange amount
  Future<ExchangeQuoteModel> getQuote({
    required String fromCurrency,
    required String toCurrency,
    required double amount,
  }) async {
    try {
      final response = await _apiClient.dio.get(
        ApiConstants.exchangeQuote,
        queryParameters: {
          'from': fromCurrency,
          'to': toCurrency,
          'amount': amount,
        },
      );
      return ExchangeQuoteModel.fromJson(response.data);
    } on DioException catch (e) {
      throw ApiException.fromResponse(e.response?.statusCode, e.response?.data);
    } catch (e) {
      throw ApiException(message: 'خطأ أثناء طلب تسعيرة الصرف: $e');
    }
  }

  /// Execute an exchange using a quote ID
  /// Uses Idempotency-Key header to prevent duplicate financial operations
  Future<ExchangeResultModel> executeExchange(String quoteId) async {
    try {
      final idempotencyKey = _uuid.v4();
      final response = await _apiClient.dio.post(
        ApiConstants.exchangeExecute,
        data: {'quoteId': quoteId},
        options: Options(
          headers: {'Idempotency-Key': idempotencyKey},
        ),
      );
      return ExchangeResultModel.fromJson(response.data);
    } on DioException catch (e) {
      throw ApiException.fromResponse(e.response?.statusCode, e.response?.data);
    } catch (e) {
      throw ApiException(message: 'خطأ أثناء تنفيذ المصارفة: $e');
    }
  }
}
