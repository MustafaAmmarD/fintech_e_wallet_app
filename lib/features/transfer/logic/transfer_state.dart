import 'package:equatable/equatable.dart';
import '../data/transfer_models.dart';

abstract class TransferState extends Equatable {
  const TransferState();

  @override
  List<Object?> get props => [];
}

/// Initial state — user is entering phone + amount
class TransferInitial extends TransferState {}

/// Loading — waiting for backend response
class TransferLoading extends TransferState {}

/// Preview loaded — showing fee breakdown to user before confirming
class TransferPreviewLoaded extends TransferState {
  final TransferPreviewResponse preview;
  final TransferPreviewRequest request;

  const TransferPreviewLoaded({required this.preview, required this.request});

  @override
  List<Object?> get props => [preview, request];
}

/// Executing — user confirmed, waiting for backend to move money
class TransferExecuting extends TransferState {}

/// Success — transfer completed
class TransferSuccess extends TransferState {
  final TransferResult result;

  const TransferSuccess(this.result);

  @override
  List<Object?> get props => [result];
}

/// Error — something went wrong
class TransferError extends TransferState {
  final String message;

  const TransferError(this.message);

  @override
  List<Object?> get props => [message];
}

/// Claiming a pending transfer
class TransferClaiming extends TransferState {}

/// Successfully claimed a pending transfer
class TransferClaimSuccess extends TransferState {}

/// Canceling a pending transfer
class TransferCanceling extends TransferState {}

/// Successfully canceled a pending transfer
class TransferCancelSuccess extends TransferState {}
