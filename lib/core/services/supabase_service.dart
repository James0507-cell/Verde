import 'dart:async';

import 'package:supabase_flutter/supabase_flutter.dart';

/// Thin wrapper around the Supabase client for service discovery.
class SupabaseService {
  SupabaseService({SupabaseClient? client})
      : _client = client ?? Supabase.instance.client;

  final SupabaseClient _client;

  SupabaseClient get client => _client;
  GoTrueClient get auth => _client.auth;
  SupabaseQueryBuilder from(String table) => _client.from(table);
  RealtimeClient get realtime => _client.realtime;

  User? get currentUser => _client.auth.currentUser;
  bool get isAuthenticated => currentUser != null;

  Future<AuthResponse> signInWithEmail(String email, String password) =>
      _client.auth.signInWithPassword(email: email, password: password);

  Future<AuthResponse> signUpWithEmail(
    String email,
    String password, {
    Map<String, dynamic>? data,
  }) =>
      _client.auth.signUp(
        email: email,
        password: password,
        data: data,
      );

  Future<OAuthResponse> signInWithGoogle({String? redirectTo}) =>
      _client.auth.getOAuthSignInUrl(
        provider: OAuthProvider.google,
        redirectTo: redirectTo,
      );

  Future<OAuthResponse> signInWithApple({String? redirectTo}) =>
      _client.auth.getOAuthSignInUrl(
        provider: OAuthProvider.apple,
        redirectTo: redirectTo,
      );

  Future<void> signOut() => _client.auth.signOut();

  Stream<AuthState> get authStateChanges => _client.auth.onAuthStateChange;

  StreamSubscription<AuthState> listenAuthState(
    void Function(AuthState data) onData,
  ) =>
      _client.auth.onAuthStateChange.listen(onData);
}
