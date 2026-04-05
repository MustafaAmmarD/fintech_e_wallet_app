import 'package:equatable/equatable.dart';
import '../data/bill_models.dart';

abstract class BillState extends Equatable {
  const BillState();

  @override
  List<Object?> get props => [];
}

class BillInitial extends BillState {}

// ── Billers List State ──────────────────────────────────────────────────────

class BillersLoading extends BillState {}

class BillersLoaded extends BillState {
  final List<BillerModel> billers;
  final String? selectedCategory; // If null, means "All"

  const BillersLoaded({required this.billers, this.selectedCategory});

  @override
  List<Object?> get props => [billers, selectedCategory];
}

class BillersError extends BillState {
  final String message;
  const BillersError(this.message);

  @override
  List<Object?> get props => [message];
}

// ── Bill Preview State ──────────────────────────────────────────────────────

class BillPreviewLoading extends BillState {}

class BillPreviewSuccess extends BillState {
  final BillPreviewResponse previewData;
  final BillPaymentRequest request; // Keep request to pass to execute

  const BillPreviewSuccess({required this.previewData, required this.request});

  @override
  List<Object?> get props => [previewData, request];
}

class BillPreviewError extends BillState {
  final String message;
  const BillPreviewError(this.message);

  @override
  List<Object?> get props => [message];
}

// ── Bill Execute State ──────────────────────────────────────────────────────

class BillExecuteLoading extends BillState {
  final BillPreviewResponse previewData; // Keeping data for UI while loading
  const BillExecuteLoading(this.previewData);

  @override
  List<Object?> get props => [previewData];
}

class BillExecuteSuccess extends BillState {
  final BillExecutionResult result;
  const BillExecuteSuccess(this.result);

  @override
  List<Object?> get props => [result];
}

class BillExecuteError extends BillState {
  final String message;
  final BillPreviewResponse previewData; // keeping to allow retry

  const BillExecuteError({required this.message, required this.previewData});

  @override
  List<Object?> get props => [message, previewData];
}
