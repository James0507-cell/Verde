import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../core/services/supabase_service.dart';

/// Data source for authentication operations.
class AuthRepository {
  AuthRepository(this._supabase);

  final SupabaseService _supabase;

  bool get isAuthenticated => _supabase.isAuthenticated;
  User? get currentUser => _supabase.currentUser;

  Future<AuthResponse> signInWithEmail(String email, String password) =>
      _supabase.signInWithEmail(email, password);

  Future<AuthResponse> signUpWithEmail(
    String email,
    String password, {
    Map<String, dynamic>? data,
  }) =>
      _supabase.signUpWithEmail(email, password, data: data);

  Future<void> signOut() => _supabase.signOut();
}
