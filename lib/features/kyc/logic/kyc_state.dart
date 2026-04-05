import 'package:equatable/equatable.dart';
import '../data/kyc_models.dart';

abstract class KycState extends Equatable {
  const KycState();

  @override
  List<Object?> get props => [];
}

/// Initial state before any status is loaded
class KycInitial extends KycState {}

/// Loading KYC status from the backend
class KycStatusLoading extends KycState {}

/// KYC status successfully retrieved
class KycStatusLoaded extends KycState {
  final KycStatusModel status;

  const KycStatusLoaded(this.status);

  @override
  List<Object?> get props => [status];
}

/// Uploading KYC documents to the backend
class KycUploadInProgress extends KycState {}

/// Upload completed successfully
class KycUploadSuccess extends KycState {}

/// General error for taking status or uploading
class KycError extends KycState {
  final String message;

  const KycError(this.message);

  @override
  List<Object?> get props => [message];
}
