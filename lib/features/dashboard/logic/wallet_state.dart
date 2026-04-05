import 'package:equatable/equatable.dart';
import '../data/models/transaction_model.dart';
import '../data/models/wallet_model.dart';

abstract class WalletState extends Equatable {
  const WalletState();

  @override
  List<Object?> get props => [];
}

class DashboardInitial extends WalletState {}

class DashboardLoading extends WalletState {}

class DashboardLoaded extends WalletState {
  final List<WalletModel> wallets;
  final List<TransactionModel> recentTransactions;

  const DashboardLoaded({
    required this.wallets,
    required this.recentTransactions,
  });

  @override
  List<Object?> get props => [wallets, recentTransactions];
}

class DashboardError extends WalletState {
  final String message;

  const DashboardError(this.message);

  @override
  List<Object?> get props => [message];
}
