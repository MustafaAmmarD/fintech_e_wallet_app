import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/network/api_exception.dart';
import '../../dashboard/data/wallet_repository.dart';
import '../../dashboard/data/models/transaction_model.dart';
import 'history_state.dart';

class HistoryCubit extends Cubit<HistoryState> {
  final WalletRepository _repository;
  String? _currentWalletId;

  HistoryCubit(this._repository) : super(HistoryInitial());

  /// Load the first page of history
  Future<void> loadInitialHistory(String walletId, {String? filterType}) async {
    _currentWalletId = walletId;
    emit(HistoryLoading());
    try {
      final response = await _repository.getTransactions(
        walletId,
        page: 0,
        size: 20,
        type: filterType,
      );

      final isMax = response.page >= (response.totalPages - 1) || response.totalPages == 0;

      emit(HistoryLoaded(
        transactions: response.content,
        currentPage: response.page,
        hasReachedMax: isMax,
        filterType: filterType,
      ));
    } on ApiException catch (e) {
      emit(HistoryError(e.message));
    } catch (e) {
      emit(const HistoryError('حدث خطأ أثناء الاتصال بالخادم.'));
    }
  }

  /// Load the next page when scrolling down
  Future<void> loadMore() async {
    if (_currentWalletId == null || state is! HistoryLoaded) return;

    final currentState = state as HistoryLoaded;
    if (currentState.hasReachedMax || currentState.isFetchingMore) return;

    // Show silent loading
    emit(currentState.copyWith(isFetchingMore: true));

    try {
      final nextPage = currentState.currentPage + 1;
      final response = await _repository.getTransactions(
        _currentWalletId!,
        page: nextPage,
        size: 20,
        type: currentState.filterType,
      );

      final isMax = response.page >= (response.totalPages - 1);
      final updatedList = List<TransactionModel>.from(currentState.transactions)..addAll(response.content);

      emit(HistoryLoaded(
        transactions: updatedList,
        currentPage: response.page,
        hasReachedMax: isMax,
        filterType: currentState.filterType,
      ));
    } on ApiException catch (_) {
      // Revert loading flag, don't show full screen error for pagination errors
      emit(currentState.copyWith(isFetchingMore: false));
    } catch (_) {
      emit(currentState.copyWith(isFetchingMore: false));
    }
  }

  /// Filter results (reloads from page 0)
  Future<void> filterByType(String? filterType) async {
    if (_currentWalletId == null) return;
    await loadInitialHistory(_currentWalletId!, filterType: filterType);
  }
}
