import 'package:supabase_flutter/supabase_flutter.dart';

/// Represents the authentication state of the app.
enum AuthStatus { unknown, authenticated, unauthenticated, emailConfirmationSent }

/// Serializable auth state for providers.
class AuthState {
  final AuthStatus status;
  final User? user;
  final String? error;
  final bool isLoading;
  final String? message;

  const AuthState({
    this.status = AuthStatus.unknown,
    this.user,
    this.error,
    this.isLoading = false,
    this.message,
  });

  AuthState copyWith({
    AuthStatus? status,
    User? user,
    String? error,
    bool? isLoading,
    String? message,
  }) =>
      AuthState(
        status: status ?? this.status,
        user: user ?? this.user,
        error: error,
        isLoading: isLoading ?? this.isLoading,
        message: message ?? this.message,
      );

  bool get isAuthenticated => status == AuthStatus.authenticated;
  bool get needsEmailConfirmation => status == AuthStatus.emailConfirmationSent;
}
