import 'package:flutter_bloc/flutter_bloc.dart';
import '../data/referral_repository.dart';
import 'referral_state.dart';

class ReferralCubit extends Cubit<ReferralState> {
  final ReferralRepository _repository;

  ReferralCubit(this._repository) : super(ReferralInitial());

  Future<void> fetchReferralCode() async {
    emit(ReferralLoading());
    try {
      final data = await _repository.getMyReferralCode();
      emit(ReferralLoaded(data));
    } catch (e) {
      emit(ReferralError(e.toString()));
    }
  }
}
