import 'package:equatable/equatable.dart';
import '../../dashboard/data/models/transaction_model.dart';

abstract class HistoryState extends Equatable {
  const HistoryState();

  @override
  List<Object?> get props => [];
}

class HistoryInitial extends HistoryState {}

class HistoryLoading extends HistoryState {}

class HistoryLoaded extends HistoryState {
  final List<TransactionModel> transactions;
  final int currentPage;
  final bool hasReachedMax;
  final String? filterType; // e.g., 'DEBIT', 'CREDIT', or null
  final bool isFetchingMore; // true when fetching next page silently

  const HistoryLoaded({
    required this.transactions,
    required this.currentPage,
    required this.hasReachedMax,
    this.filterType,
    this.isFetchingMore = false,
  });

  HistoryLoaded copyWith({
    List<TransactionModel>? transactions,
    int? currentPage,
    bool? hasReachedMax,
    String? filterType,
    bool? isFetchingMore,
  }) {
    return HistoryLoaded(
      transactions: transactions ?? this.transactions,
      currentPage: currentPage ?? this.currentPage,
      hasReachedMax: hasReachedMax ?? this.hasReachedMax,
      filterType: filterType ?? this.filterType,
      isFetchingMore: isFetchingMore ?? this.isFetchingMore,
    );
  }

  @override
  List<Object?> get props => [
        transactions,
        currentPage,
        hasReachedMax,
        filterType,
        isFetchingMore,
      ];
}

class HistoryError extends HistoryState {
  final String message;

  const HistoryError(this.message);

  @override
  List<Object?> get props => [message];
}
