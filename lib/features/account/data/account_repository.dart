import 'dart:io';

import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../core/services/supabase_service.dart';
import '../domain/user_profile.dart';

/// Data source for user profile management.
class AccountRepository {
  AccountRepository({required SupabaseService supabase})
      : _supabase = supabase;

  final SupabaseService _supabase;

  Future<UserProfile?> fetchProfile() async {
    final userId = _supabase.currentUser?.id;
    if (userId == null) return null;

    final data = await _supabase
        .from('profiles')
        .select()
        .eq('id', userId)
        .maybeSingle();

    if (data == null) return null;
    return UserProfile.fromJson(Map<String, dynamic>.from(data));
  }

  Future<void> updateProfile(Map<String, dynamic> updates) async {
    final userId = _supabase.currentUser?.id;
    if (userId == null) return;

    await _supabase.from('profiles').update(updates).eq('id', userId);
  }

  Future<void> uploadAvatar(String filePath) async {
    final userId = _supabase.currentUser?.id;
    if (userId == null) return;

    final bytes = await File(filePath).readAsBytes();
    final ext = filePath.split('.').last;
    final path = 'avatars/$userId.$ext';

    await _supabase.client.storage.from('profiles').uploadBinary(
          path,
          bytes,
          fileOptions: const FileOptions(upsert: true),
        );

    final url = _supabase.client.storage.from('profiles').getPublicUrl(path);

    await _supabase.from('profiles').update({'avatar_url': url}).eq('id', userId);
  }

  Future<void> deleteAccount() async {
    final userId = _supabase.currentUser?.id;
    if (userId == null) return;

    await _supabase.from('profiles').delete().eq('id', userId);
    await _supabase.auth.admin.deleteUser(userId);
  }
}
