import 'package:equatable/equatable.dart';
import '../data/settings_models.dart';

abstract class SettingsState extends Equatable {
  const SettingsState();
  @override
  List<Object?> get props => [];
}

class SettingsInitial extends SettingsState {}

// ── Profile ─────────────────────────────────────────────────────────────────

class ProfileLoading extends SettingsState {}

class ProfileLoaded extends SettingsState {
  final UserProfileModel profile;
  const ProfileLoaded(this.profile);

  @override
  List<Object?> get props => [profile];
}

class ProfileError extends SettingsState {
  final String message;
  const ProfileError(this.message);

  @override
  List<Object?> get props => [message];
}

// ── Limits ──────────────────────────────────────────────────────────────────

class LimitsLoading extends SettingsState {}

class LimitsLoaded extends SettingsState {
  final List<TransactionLimitModel> limits;
  const LimitsLoaded(this.limits);

  @override
  List<Object?> get props => [limits];
}

class LimitsError extends SettingsState {
  final String message;
  const LimitsError(this.message);

  @override
  List<Object?> get props => [message];
}

// ── Privacy ─────────────────────────────────────────────────────────────────

class PrivacyLoading extends SettingsState {}

class PrivacyLoaded extends SettingsState {
  final PrivacySettingsModel settings;
  const PrivacyLoaded(this.settings);

  @override
  List<Object?> get props => [settings];
}

class PrivacyError extends SettingsState {
  final String message;
  const PrivacyError(this.message);

  @override
  List<Object?> get props => [message];
}

// ── Password ─────────────────────────────────────────────────────────────────

class PasswordChanging extends SettingsState {}
class PasswordChanged extends SettingsState {}

class PasswordError extends SettingsState {
  final String message;
  const PasswordError(this.message);

  @override
  List<Object?> get props => [message];
}
