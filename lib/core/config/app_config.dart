import 'package:flutter/foundation.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

/// Centralized application configuration loaded from environment variables.
///
/// All external API keys, service URLs, and environment-specific settings
/// are accessed through this single source of truth. Values are resolved
/// at startup from the `.env` file and cached for the lifetime of the app.
abstract final class AppConfig {
  // ── Supabase ──────────────────────────────────────────────────────────
  static String get supabaseUrl => _require('SUPABASE_URL');
  static String get supabasePublishableKey => _require('SUPABASE_PUBLISHABLE_KEY');
  static String get supabaseMobileRedirectUrl =>
      _require('SUPABASE_MOBILE_REDIRECT_URL');

  // ── Mapbox ────────────────────────────────────────────────────────────
  static String get mapboxAccessToken => _require('MAPBOX_ACCESS_TOKEN');

  // ── OpenRouteService ──────────────────────────────────────────────────
  static String get openRouteServiceApiKey => _require('OPENROUTESERVICE_API_KEY');
  static const String openRouteServiceUrl =
      'https://api.openrouteservice.org/v2/directions';

  // ── Scraper / Places API ──────────────────────────────────────────────
  static const bool useNewPlacesApi = true;
  static String get placesApiBaseUrl =>
      _optional('PLACES_API_BASE_URL') ?? _defaultPlacesBaseUrl;

  // ── Hotels / Stays API ────────────────────────────────────────────────
  static String get hotelsApiBaseUrl =>
      _optional('HOTELS_API_BASE_URL') ??
      _optional('SCRAPER_API_BASE_URL') ??
      _defaultHotelsBaseUrl;

  // ── Flights API ───────────────────────────────────────────────────────
  static String get flightsApiBaseUrl =>
      _optional('FLIGHTS_API_BASE_URL') ?? _defaultFlightsBaseUrl;

  // ── Trip AI API ───────────────────────────────────────────────────────
  static String get tripAiBaseUrl =>
      _optional('TRIP_AI_BASE_URL') ?? _defaultTripAiBaseUrl;

  // ── Censor Service ────────────────────────────────────────────────────
  static String get censorServiceUrl =>
      _optional('CENSOR_SERVICE_URL') ?? 'http://localhost:8004';

  // ── Firebase (optional) ───────────────────────────────────────────────
  static String? get firebaseApiKey => _optional('FIREBASE_API_KEY');
  static String? get firebaseAppId => _optional('FIREBASE_APP_ID');
  static String? get firebaseProjectId => _optional('FIREBASE_PROJECT_ID');
  static String? get firebaseMessagingSenderId =>
      _optional('FIREBASE_MESSAGING_SENDER_ID');
  static String? get firebaseIosBundleId => _optional('FIREBASE_IOS_BUNDLE_ID');

  // ── Platform-aware defaults ───────────────────────────────────────────
  static const String _defaultPlacesBaseUrl =
      'https://googlemapsscrapper-production-b1a1.up.railway.app';

  static String get _defaultHotelsBaseUrl {
    if (kIsWeb) return 'http://127.0.0.1:8000';
    return switch (defaultTargetPlatform) {
      TargetPlatform.android => 'http://10.0.2.2:8000',
      _ => 'http://127.0.0.1:8000',
    };
  }

  static String get _defaultFlightsBaseUrl {
    if (kIsWeb) return 'http://127.0.0.1:8001';
    return switch (defaultTargetPlatform) {
      TargetPlatform.android => 'http://10.0.2.2:8001',
      _ => 'http://127.0.0.1:8001',
    };
  }

  static String get _defaultTripAiBaseUrl {
    if (kIsWeb) return 'http://127.0.0.1:8003';
    return switch (defaultTargetPlatform) {
      TargetPlatform.android => 'http://10.0.2.2:8003',
      _ => 'http://127.0.0.1:8003',
    };
  }

  // ── Helpers ───────────────────────────────────────────────────────────
  /// Whether to crash on missing env vars (true in release) or
  /// gracefully log fallback defaults (false in dev).
  static const bool strict = false;

  static String _require(String key) {
    if (!strict) return _optional(key) ?? 'MISSING_$key';
    final value = dotenv.env[key]?.trim();
    if (value == null || value.isEmpty) {
      throw StateError('Missing required environment variable: $key');
    }
    return value;
  }

  static String? _optional(String key) {
    final value = dotenv.env[key]?.trim();
    if (value == null || value.isEmpty) return null;
    return value;
  }
}
