import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/network/api_exception.dart';
import '../data/exchange_repository.dart';
import 'exchange_state.dart';

class ExchangeCubit extends Cubit<ExchangeState> {
  final ExchangeRepository _repository;

  ExchangeCubit(this._repository) : super(ExchangeInitial());

  /// Load available exchange rates
  Future<void> loadRates() async {
    emit(ExchangeRatesLoading());
    try {
      final rates = await _repository.getRates();
      emit(ExchangeRatesLoaded(rates));
    } on ApiException catch (e) {
      emit(ExchangeError(e.message));
    } catch (e) {
      emit(ExchangeError('حدث خطأ أثناء تحميل أسعار الصرف'));
    }
  }

  /// Request a quote
  Future<void> requestQuote({
    required String fromCurrency,
    required String toCurrency,
    required double amount,
  }) async {
    // Save current rates if we are in rates loaded state so we don't lose them
    // But since we navigate to a new screen or use a dialog, we can just jump to QuoteLoading
    emit(ExchangeQuoteLoading());
    try {
      final quote = await _repository.getQuote(
        fromCurrency: fromCurrency,
        toCurrency: toCurrency,
        amount: amount,
      );
      emit(ExchangeQuoteLoaded(quote));
    } on ApiException catch (e) {
      emit(ExchangeError(e.message));
      // Optionally reload rates here if needed
    } catch (e) {
      emit(ExchangeError('حدث خطأ أثناء طلب تسعيرة الصرف'));
    }
  }

  /// Execute an exchange
  Future<void> executeExchange(String quoteId) async {
    emit(ExchangeExecuting());
    try {
      final result = await _repository.executeExchange(quoteId);
      emit(ExchangeSuccess(result));
    } on ApiException catch (e) {
      emit(ExchangeError(e.message));
    } catch (e) {
      emit(ExchangeError('حدث خطأ أثناء تنفيذ المصارفة'));
    }
  }

  /// Reset to rates state manually
  void resetToRates() {
    loadRates();
  }
}
