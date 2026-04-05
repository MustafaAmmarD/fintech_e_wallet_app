import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/network/api_exception.dart';
import '../data/auth_repository.dart';
import '../../kyc/data/kyc_repository.dart';
import 'auth_state.dart';

/// ============================================================
/// AuthCubit — Authentication Logic (State Management)
/// ============================================================
/// Connects the UI to the AuthRepository.
///
/// WHY Cubit: It isolates business logic from the UI. The UI
/// just calls `login()` and listens to state changes (Loading,
/// Success, Failure) to update widgets/navigation.
/// ============================================================

class AuthCubit extends Cubit<AuthState> {
  final AuthRepository _repository;
  final KycRepository _kycRepository;

  AuthCubit(this._repository, this._kycRepository) : super(AuthInitial());

  /// ── Check Auth Status ──────────────────────────────────
  /// Called on Splash Screen to decide where to navigate.
  Future<void> checkAuthStatus() async {
    emit(AuthCheckInProgress());

    // Add small delay so the splash screen isn't instantly skipped,
    // allowing the user to see the brand briefly.
    await Future.delayed(const Duration(seconds: 2));

    try {
      final isLoggedIn = await _repository.isLoggedIn();
      if (isLoggedIn) {
        emit(AuthAuthenticated());
      } else {
        emit(AuthUnauthenticated());
      }
    } catch (_) {
      emit(AuthUnauthenticated());
    }
  }

  /// ── Login ──────────────────────────────────────────────
  Future<void> login(String phoneNumber, String password) async {
    emit(LoginLoading());
    try {
      await _repository.login(phoneNumber, password);
      // Wait a tiny bit to ensure secure storage writes finish
      await Future.delayed(const Duration(milliseconds: 100));
      emit(LoginSuccess());
    } on ApiException catch (e) {
      emit(LoginFailure(e.message));
    } catch (e) {
      emit(LoginFailure('خطأ غير متوقع: $e'));
    }
  }

  /// ── Register ───────────────────────────────────────────
  Future<void> register({
    required String phoneNumber,
    required String password,
    required String fullName,
    String? email,
    String? englishFullName,
    String? gender,
    String? dateOfBirth,
    String? idNumber,
    String? maritalStatus,
    String? idFrontPath,
    String? idBackPath,
    String? selfiePath,
  }) async {
    emit(RegisterLoading());
    try {
      // 1. Create account
      await _repository.register(
        phoneNumber: phoneNumber,
        password: password,
        fullName: fullName,
        email: email,
        englishFullName: englishFullName,
        gender: gender,
        dateOfBirth: dateOfBirth,
        idNumber: idNumber,
        maritalStatus: maritalStatus,
      );

      // 2. Automatically log in to get accessToken
      await _repository.login(phoneNumber, password);
      // Wait a tiny bit to ensure secure storage writes finish
      await Future.delayed(const Duration(milliseconds: 100));

      // 3. Upload KYC images if they were provided
      if (idFrontPath != null && idBackPath != null && selfiePath != null) {
        await _kycRepository.uploadKycDocuments(
          idFrontPath: idFrontPath,
          idBackPath: idBackPath,
          selfiePath: selfiePath,
        );
      }

      emit(RegisterSuccess());
    } on ApiException catch (e) {
      emit(RegisterFailure(e.message));
    } catch (e) {
      emit(
        RegisterFailure(
          'حدث خطأ أثناء الإنشاء. تأكد من البيانات ودقة الاتصال.',
        ),
      );
    }
  }

  /// ── Logout ──────────────────────────────────────────────
  Future<void> logout() async {
    emit(LogoutLoading());
    try {
      await _repository.logout();
      emit(LogoutSuccess());
    } catch (_) {
      // Even if it fails, SecureStorage is cleared in repository `finally` block
      emit(LogoutSuccess());
    }
  }
}
