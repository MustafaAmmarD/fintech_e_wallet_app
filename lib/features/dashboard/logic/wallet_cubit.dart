import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/network/api_exception.dart';
import '../data/wallet_repository.dart';
import 'wallet_state.dart';

class WalletCubit extends Cubit<WalletState> {
  final WalletRepository _repository;

  WalletCubit(this._repository) : super(DashboardInitial());

  /// Fetch wallets and then transactions for the first wallet
  Future<void> loadDashboardData() async {
    emit(DashboardLoading());
    try {
      final wallets = await _repository.getWallets();
      
      // Bill payments always post to the YER wallet.
      // We must use the YER wallet specifically — not just wallets.first —
      // because the list order is undefined and SAR/USD wallets have no bill transactions.
      final transactionWallet = wallets.firstWhere(
        (w) => w.currency == 'YER',
        orElse: () => wallets.isNotEmpty ? wallets.first : throw Exception('No wallets found'),
      );

      final transactions = await _repository
          .getTransactions(transactionWallet.id)
          .then((p) => p.content);
          
      emit(DashboardLoaded(
        wallets: wallets,
        recentTransactions: transactions,
      ));
    } on ApiException catch (e) {
      emit(DashboardError(e.message));
    } catch (e) {
      emit(DashboardError('حدث خطأ أثناء الاتصال بالخادم.'));
    }
  }

  /// Manually trigger a refresh of the dashboard
  Future<void> refreshDashboard() async {
    await loadDashboardData();
  }
}
