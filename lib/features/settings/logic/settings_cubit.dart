import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/network/api_exception.dart';
import '../data/settings_models.dart';
import '../data/settings_repository.dart';
import 'settings_state.dart';

class SettingsCubit extends Cubit<SettingsState> {
  final SettingsRepository _repository;

  SettingsCubit(this._repository) : super(SettingsInitial());

  Future<void> loadProfile() async {
    emit(ProfileLoading());
    try {
      final profile = await _repository.getProfile();
      emit(ProfileLoaded(profile));
    } on ApiException catch (e) {
      emit(ProfileError(e.message));
    } catch (e) {
      emit(const ProfileError('حدث خطأ أثناء تحميل بيانات الحساب'));
    }
  }

  Future<void> loadLimits() async {
    emit(LimitsLoading());
    try {
      final limits = await _repository.getLimits();
      emit(LimitsLoaded(limits));
    } on ApiException catch (e) {
      emit(LimitsError(e.message));
    } catch (e) {
      emit(const LimitsError('حدث خطأ أثناء تحميل السقوف'));
    }
  }

  Future<void> loadPrivacySettings() async {
    emit(PrivacyLoading());
    try {
      final settings = await _repository.getPrivacySettings();
      emit(PrivacyLoaded(settings));
    } on ApiException catch (e) {
      emit(PrivacyError(e.message));
    } catch (e) {
      emit(const PrivacyError('حدث خطأ أثناء تحميل إعدادات الخصوصية'));
    }
  }

  Future<void> updateNameVisibility({required bool showFullName}) async {
    try {
      await _repository.updateNameVisibility(showFullName: showFullName);
      emit(PrivacyLoaded(
        (state is PrivacyLoaded)
            ? (state as PrivacyLoaded).settings
            : PrivacySettingsModel(showFullName: showFullName),
      ));
    } on ApiException catch (e) {
      emit(PrivacyError(e.message));
    } catch (e) {
      emit(const PrivacyError('تعذر تحديث الإعدادات'));
    }
  }

  Future<void> changePassword({
    required String oldPassword,
    required String newPassword,
  }) async {
    emit(PasswordChanging());
    try {
      await _repository.changePassword(oldPassword: oldPassword, newPassword: newPassword);
      emit(PasswordChanged());
    } on ApiException catch (e) {
      emit(PasswordError(e.message));
    } catch (e) {
      emit(const PasswordError('تعذر تغيير كلمة المرور'));
    }
  }
}
