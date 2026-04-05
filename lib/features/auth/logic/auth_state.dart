import 'package:equatable/equatable.dart';

/// ============================================================
/// AuthState — Authentication States
/// ============================================================
/// Represents all possible states of the authentication feature.
///
/// WHY Equatable: It tells bloc when two states are identical
/// so it doesn't rebuild the UI unnecessarily.
/// ============================================================

abstract class AuthState extends Equatable {
  const AuthState();

  @override
  List<Object?> get props => [];
}

/// Initial state (before any action)
class AuthInitial extends AuthState {}

/// Check if user is logged in (used during Splash Screen)
class AuthCheckInProgress extends AuthState {}

class AuthAuthenticated extends AuthState {}

class AuthUnauthenticated extends AuthState {}

/// Login States
class LoginLoading extends AuthState {}

class LoginSuccess extends AuthState {}

class LoginFailure extends AuthState {
  final String message;
  const LoginFailure(this.message);

  @override
  List<Object?> get props => [message];
}

/// Register States
class RegisterLoading extends AuthState {}

class RegisterSuccess extends AuthState {}

class RegisterFailure extends AuthState {
  final String message;
  const RegisterFailure(this.message);

  @override
  List<Object?> get props => [message];
}

/// Logout States
class LogoutLoading extends AuthState {}

class LogoutSuccess extends AuthState {}
