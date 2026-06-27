import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/services/supabase_service.dart';
import '../../data/auth_repository.dart';
import '../../domain/auth_state.dart';

// ── Providers ────────────────────────────────────────────────────────────

final supabaseServiceProvider = Provider<SupabaseService>((ref) {
  return SupabaseService();
});

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  return AuthRepository(ref.watch(supabaseServiceProvider));
});

final authProvider = AsyncNotifierProvider<AuthNotifier, AuthState>(AuthNotifier.new);

// ── Notifier ──────────────────────────────────────────────────────────────

class AuthNotifier extends AsyncNotifier<AuthState> {
  @override
  Future<AuthState> build() async {
    final supabase = ref.read(supabaseServiceProvider);
    final session = supabase.client.auth.currentSession;

    if (session != null) {
      return AuthState(
        status: AuthStatus.authenticated,
        user: supabase.currentUser,
      );
    }
    return const AuthState(status: AuthStatus.unauthenticated);
  }

  Future<void> signInWithEmail(String email, String password) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      final repo = ref.read(authRepositoryProvider);
      final response = await repo.signInWithEmail(email, password);
      return AuthState(
        status: AuthStatus.authenticated,
        user: response.user,
      );
    });
  }

  Future<void> signUpWithEmail(
    String email,
    String password, {
    Map<String, dynamic>? data,
  }) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      final repo = ref.read(authRepositoryProvider);
      final response = await repo.signUpWithEmail(email, password, data: data);

      // If a session is returned, the user is auto-confirmed
      if (response.session != null) {
        return AuthState(
          status: AuthStatus.authenticated,
          user: response.user,
        );
      }
      // Email confirmation is required — return a special state
      return AuthState(
        status: AuthStatus.emailConfirmationSent,
        user: response.user,
        message: 'Check your email for a confirmation link to complete sign-up.',
      );
    });
  }

  Future<void> signInWithGoogle() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      final supabase = ref.read(supabaseServiceProvider);
      await supabase.signInWithGoogle();
      return const AuthState(status: AuthStatus.unauthenticated);
    });
  }

  Future<void> signInWithApple() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      final supabase = ref.read(supabaseServiceProvider);
      await supabase.signInWithApple();
      return const AuthState(status: AuthStatus.unauthenticated);
    });
  }

  Future<void> signOut() async {
    await ref.read(authRepositoryProvider).signOut();
    state = const AsyncValue.data(AuthState(status: AuthStatus.unauthenticated));
  }

  void clearMessage() {
    final current = state.valueOrNull;
    if (current != null && current.message != null) {
      state = AsyncValue.data(current.copyWith(message: null));
    }
  }
}
