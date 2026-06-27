import 'package:flutter/foundation.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:mapbox_maps_flutter/mapbox_maps_flutter.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'app_config.dart';

/// Bootstraps external services at application startup.
abstract final class EnvConfig {
  static bool _initialized = false;

  static Future<void> initialize() async {
    if (_initialized) return;

    try {
      await dotenv.load(fileName: '.env');
    } catch (e) {
      debugPrint('EnvConfig: dotenv load failed — $e');
    }

    try {
      final token = AppConfig.mapboxAccessToken;
      if (!token.startsWith('MISSING_')) {
        MapboxOptions.setAccessToken(token);
      }
    } catch (e) {
      debugPrint('EnvConfig: Mapbox init failed — $e');
    }

    try {
      await Supabase.initialize(
        url: AppConfig.supabaseUrl,
        anonKey: AppConfig.supabasePublishableKey,
      );
    } catch (e) {
      debugPrint('EnvConfig: Supabase init failed — $e');
    }

    _initialized = true;
  }

  static String? get redirectTo =>
      kIsWeb ? null : AppConfig.supabaseMobileRedirectUrl;
}

/// Convenience getter for the Supabase client.
SupabaseClient get supabase => Supabase.instance.client;
