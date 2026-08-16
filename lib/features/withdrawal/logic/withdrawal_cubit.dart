import 'package:flutter_bloc/flutter_bloc.dart';
import '../data/withdrawal_repository.dart';
import '../../dashboard/data/wallet_repository.dart';

import 'withdrawal_state.dart';

class WithdrawalCubit extends Cubit<WithdrawalState> {
  final WithdrawalRepository _withdrawalRepository;
  final WalletRepository _walletRepository;

  WithdrawalCubit(this._withdrawalRepository, this._walletRepository)
      : super(WithdrawalInitial());

  Future<void> loadWithdrawalData() async {
    emit(WithdrawalLoading());
    try {
      final wallets = await _walletRepository.getWallets();
      final requests = await _withdrawalRepository.getMyWithdrawalRequests();

      final activeRequests = requests
          .where((r) => r.status.name.toUpperCase() == 'PENDING')
          .toList();
      final pastRequests = requests
          .where((r) => r.status.name.toUpperCase() != 'PENDING')
          .toList();

      emit(WithdrawalLoaded(
        activeRequests: activeRequests,
        pastRequests: pastRequests,
        wallets: wallets,
      ));
    } catch (e) {
      emit(WithdrawalError(e.toString()));
    }
  }

  Future<void> requestWithdrawal({
    required String walletId,
    required double amount,
    required String currency,
  }) async {
    final currentState = state;
    if (currentState is WithdrawalLoaded) {
      emit(WithdrawalActionLoading(
        activeRequests: currentState.activeRequests,
        pastRequests: currentState.pastRequests,
        wallets: currentState.wallets,
      ));

      try {
        await _withdrawalRepository.createWithdrawalRequest(
          walletId: walletId,
          amount: amount,
          currency: currency,
        );

        emit(WithdrawalActionSuccess(
          message: 'تم إنشاء طلب السحب بنجاح. يرجى التوجه لأقرب وكيل.',
          activeRequests: currentState.activeRequests,
          pastRequests: currentState.pastRequests,
          wallets: currentState.wallets,
        ));

        // Reload data to get the new request
        await loadWithdrawalData();
      } catch (e) {
        emit(WithdrawalActionError(
          error: e.toString(),
          activeRequests: currentState.activeRequests,
          pastRequests: currentState.pastRequests,
          wallets: currentState.wallets,
        ));
      }
    }
  }

  Future<void> cancelWithdrawal(String requestId) async {
    final currentState = state;
    if (currentState is WithdrawalLoaded) {
      emit(WithdrawalActionLoading(
        activeRequests: currentState.activeRequests,
        pastRequests: currentState.pastRequests,
        wallets: currentState.wallets,
      ));

      try {
        await _withdrawalRepository.cancelWithdrawalRequest(requestId);

        emit(WithdrawalActionSuccess(
          message: 'تم إلغاء طلب السحب بنجاح',
          activeRequests: currentState.activeRequests,
          pastRequests: currentState.pastRequests,
          wallets: currentState.wallets,
        ));

        // Reload data to update lists
        await loadWithdrawalData();
      } catch (e) {
        emit(WithdrawalActionError(
          error: e.toString(),
          activeRequests: currentState.activeRequests,
          pastRequests: currentState.pastRequests,
          wallets: currentState.wallets,
        ));
      }
    }
  }
}
