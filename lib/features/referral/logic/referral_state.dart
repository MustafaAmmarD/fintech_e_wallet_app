import 'package:equatable/equatable.dart';
import '../data/referral_models.dart';

abstract class ReferralState extends Equatable {
  const ReferralState();

  @override
  List<Object?> get props => [];
}

class ReferralInitial extends ReferralState {}

class ReferralLoading extends ReferralState {}

class ReferralLoaded extends ReferralState {
  final ReferralCodeModel referralData;
  const ReferralLoaded(this.referralData);

  @override
  List<Object?> get props => [referralData];
}

class ReferralError extends ReferralState {
  final String message;
  const ReferralError(this.message);

  @override
  List<Object?> get props => [message];
}
