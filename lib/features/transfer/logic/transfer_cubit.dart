import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/network/api_exception.dart';
import '../data/transfer_models.dart';
import '../data/transfer_repository.dart';
import 'transfer_state.dart';

class TransferCubit extends Cubit<TransferState> {
  final TransferRepository _repository;

  TransferCubit(this._repository) : super(TransferInitial());

  /// Step 1: Preview the transfer (shows fees, does NOT move money)
  Future<void> previewTransfer({
    required String recipientPhone,
    required double amount,
    required String currency,
  }) async {
    emit(TransferLoading());
    try {
      final request = TransferPreviewRequest(
        recipientPhone: recipientPhone,
        amount: amount,
        currency: currency,
      );
      final preview = await _repository.previewTransfer(request);
      emit(TransferPreviewLoaded(preview: preview, request: request));
    } on ApiException catch (e) {
      emit(TransferError(e.message));
    } catch (e) {
      emit(TransferError('حدث خطأ أثناء معاينة التحويل'));
    }
  }

  /// Step 2: Execute the transfer (actually moves money)
  Future<void> executeTransfer() async {
    final currentState = state;
    if (currentState is! TransferPreviewLoaded) return;

    emit(TransferExecuting());
    try {
      final result = await _repository.executeTransfer(currentState.request);
      emit(TransferSuccess(result));
    } on ApiException catch (e) {
      emit(TransferError(e.message));
    } catch (e) {
      emit(TransferError('حدث خطأ أثناء تنفيذ التحويل'));
    }
  }

  /// Reset to initial state (e.g., after success or to start over)
  void reset() {
    emit(TransferInitial());
  }

  Future<void> receiveTransfer({
    required String transferNumber,
    required String processNumber,
  }) async {
    emit(TransferClaiming());
    try {
      final request = ReceiveTransferRequest(
        transferNumber: transferNumber,
        processNumber: processNumber,
      );
      await _repository.receiveTransfer(request);
      emit(TransferClaimSuccess());
    } on ApiException catch (e) {
      emit(TransferError(e.message));
    } catch (e) {
      emit(TransferError('حدث خطأ أثناء استلام التحويل'));
    }
  }

  Future<void> cancelTransfer({
    required String transferNumber,
    required String processNumber,
    required String currency,
    required String reason,
  }) async {
    emit(TransferCanceling());
    try {
      final request = CancelTransferRequest(
        transferNumber: transferNumber,
        processNumber: processNumber,
        currency: currency,
        reason: reason,
      );
      await _repository.cancelTransfer(request);
      emit(TransferCancelSuccess());
    } on ApiException catch (e) {
      emit(TransferError(e.message));
    } catch (e) {
      emit(TransferError('حدث خطأ أثناء إلغاء التحويل'));
    }
  }
}
