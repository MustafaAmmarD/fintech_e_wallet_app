import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/network/api_exception.dart';
import '../data/kyc_repository.dart';
import 'kyc_state.dart';

class KycCubit extends Cubit<KycState> {
  final KycRepository _repository;

  KycCubit(this._repository) : super(KycInitial());

  Future<void> checkStatus() async {
    emit(KycStatusLoading());
    try {
      final status = await _repository.getKycStatus();
      emit(KycStatusLoaded(status));
    } on ApiException catch (e) {
      emit(KycError(e.message));
    } catch (e) {
      emit(KycError('حدث خطأ أثناء فحص حالة التحقق من الهوية'));
    }
  }

  Future<void> uploadDocuments({
    required String idFrontPath,
    required String idBackPath,
    required String selfiePath,
  }) async {
    emit(KycUploadInProgress());
    try {
      await _repository.uploadKycDocuments(
        idFrontPath: idFrontPath,
        idBackPath: idBackPath,
        selfiePath: selfiePath,
      );
      emit(KycUploadSuccess());
      // Re-fetch status to show it as PENDING now
      checkStatus();
    } on ApiException catch (e) {
      emit(KycError(e.message));
    } catch (e) {
      emit(KycError('حدث خطأ أثناء رفع المستندات. الرجاء المحاولة مرة أخرى'));
    }
  }
}
