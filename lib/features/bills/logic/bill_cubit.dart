import 'package:uuid/uuid.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/network/api_exception.dart';
import '../data/bill_models.dart';
import '../data/bill_repository.dart';
import 'bill_state.dart';

class BillCubit extends Cubit<BillState> {
  final BillRepository _repository;
  final Uuid _uuid;

  // Cached billers so we don't re-fetch when changing categories (unless we want to)
  List<BillerModel> _allBillers = [];

  BillCubit(this._repository) : _uuid = const Uuid(), super(BillInitial());

  /// Fetch all billers or a specific category.
  Future<void> loadBillers({String? category}) async {
    emit(BillersLoading());
    try {
      if (_allBillers.isEmpty) {
        _allBillers = await _repository.getBillers();
      }

      // If category is provided, filter locally (or we could fetch from backend again)
      // Here, relying on backend if you want, but local filtering is faster if we have all.
      // E.g. we fetch all at once initially.
      final filteredList = category == null 
          ? _allBillers 
          : _allBillers.where((b) => b.category == category).toList();

      emit(BillersLoaded(billers: filteredList, selectedCategory: category));
    } on ApiException catch (e) {
      emit(BillersError(e.message));
    } catch (e) {
      emit(const BillersError('تعذر تحميل الجهات المفوترة'));
    }
  }

  /// Request a fee preview for the bill payment
  Future<void> previewBill({
    required String billerCode,
    required String customerAccountNumber,
    required double amount,
    required String currency,
  }) async {
    emit(BillPreviewLoading());
    try {
      final request = BillPaymentRequest(
        billerCode: billerCode,
        customerAccountNumber: customerAccountNumber,
        amount: amount,
        currency: currency,
      );

      final previewResponse = await _repository.previewBill(request);
      emit(BillPreviewSuccess(previewData: previewResponse, request: request));
    } on ApiException catch (e) {
      emit(BillPreviewError(e.message));
    } catch (e) {
      emit(const BillPreviewError('تعذر التحقق من الفاتورة، يرجى المحاولة لاحقاً'));
    }
  }

  /// Execute the payment with idempotency key
  Future<void> executeBill(BillPaymentRequest request, BillPreviewResponse previewResponse) async {
    emit(BillExecuteLoading(previewResponse));
    try {
      final idempotencyKey = _uuid.v4();
      final result = await _repository.executeBill(
        request: request, 
        idempotencyKey: idempotencyKey,
      );
      
      emit(BillExecuteSuccess(result));
    } on ApiException catch (e) {
      emit(BillExecuteError(message: e.message, previewData: previewResponse));
    } catch (e) {
      emit(BillExecuteError(message: 'حدث خطأ غير معروف، يرجى التحقق من الرصيد', previewData: previewResponse));
    }
  }

  /// Reset state to safely go back
  void resetState() {
    emit(BillInitial());
  }
}
