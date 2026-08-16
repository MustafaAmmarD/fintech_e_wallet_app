import 'package:equatable/equatable.dart';
import '../data/withdrawal_request_model.dart';
import '../../dashboard/data/models/wallet_model.dart';

abstract class WithdrawalState extends Equatable {
  const WithdrawalState();

  @override
  List<Object?> get props => [];
}

class WithdrawalInitial extends WithdrawalState {}

class WithdrawalLoading extends WithdrawalState {}

class WithdrawalLoaded extends WithdrawalState {
  final List<WithdrawalRequestModel> activeRequests;
  final List<WithdrawalRequestModel> pastRequests;
  final List<WalletModel> wallets;

  const WithdrawalLoaded({
    required this.activeRequests,
    required this.pastRequests,
    required this.wallets,
  });

  @override
  List<Object?> get props => [activeRequests, pastRequests, wallets];
}

class WithdrawalActionLoading extends WithdrawalLoaded {
  const WithdrawalActionLoading({
    required super.activeRequests,
    required super.pastRequests,
    required super.wallets,
  });
}

class WithdrawalError extends WithdrawalState {
  final String message;

  const WithdrawalError(this.message);

  @override
  List<Object?> get props => [message];
}

class WithdrawalActionError extends WithdrawalLoaded {
  final String error;

  const WithdrawalActionError({
    required this.error,
    required super.activeRequests,
    required super.pastRequests,
    required super.wallets,
  });

  @override
  List<Object?> get props => [error, activeRequests, pastRequests, wallets];
}

class WithdrawalActionSuccess extends WithdrawalLoaded {
  final String message;

  const WithdrawalActionSuccess({
    required this.message,
    required super.activeRequests,
    required super.pastRequests,
    required super.wallets,
  });

  @override
  List<Object?> get props => [message, activeRequests, pastRequests, wallets];
}
