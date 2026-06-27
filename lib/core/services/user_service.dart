import 'dart:async';
import 'package:shared_preferences/shared_preferences.dart';

import 'supabase_service.dart';

/// Persists and resolves the user's adult status (18+).
class UserService {
  UserService._();

  static final UserService _instance = UserService._();
  factory UserService() => _instance;

  bool? _isAdult;
  StreamSubscription? _authSubscription;

  bool get isAdult => _isAdult ?? false;

  Future<void> initialize() async {
    _isAdult = null;
    await _loadFromCache();
  }

  void startListening(SupabaseService supabase) {
    _authSubscription?.cancel();
    _authSubscription = supabase.authStateChanges.listen((event) {
      if (event.session != null) {
        refresh(supabase);
      } else {
        _isAdult = false;
        _clearCache();
      }
    });
  }

  Future<void> refresh(SupabaseService supabase) async {
    _isAdult = await _fetchAdultStatus(supabase);
    if (_isAdult != null) {
      await _cacheAdultStatus(_isAdult!);
    }
  }

  void dispose() {
    _authSubscription?.cancel();
  }

  Future<bool> _fetchAdultStatus(SupabaseService supabase) async {
    final userId = supabase.currentUser?.id;
    if (userId == null) return false;

    try {
      final profile = await supabase
          .from('profiles')
          .select('birthday')
          .eq('id', userId)
          .maybeSingle();

      var birthdayStr = profile?['birthday'] as String?;
      birthdayStr ??= supabase
          .currentUser
          ?.userMetadata?['birthday']
          ?.toString();

      if (birthdayStr == null || birthdayStr.isEmpty) return false;

      final birthday = DateTime.tryParse(birthdayStr);
      if (birthday == null) return false;

      final now = DateTime.now();
      var age = now.year - birthday.year;
      if (now.month < birthday.month ||
          (now.month == birthday.month && now.day < birthday.day)) {
        age--;
      }
      return age >= 18;
    } catch (_) {
      return false;
    }
  }

  Future<void> _loadFromCache() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      _isAdult = prefs.getBool('user_is_adult');
    } catch (_) {
      _isAdult = null;
    }
  }

  Future<void> _cacheAdultStatus(bool value) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool('user_is_adult', value);
    } catch (_) {}
  }

  Future<void> _clearCache() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove('user_is_adult');
    } catch (_) {}
  }
}
