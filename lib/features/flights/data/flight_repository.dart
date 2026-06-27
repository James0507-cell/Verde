import 'dart:async';
import 'dart:convert';

import '../../../core/network/api_client.dart';
import '../../../core/config/app_config.dart';
import '../domain/flight_models.dart';

/// Data source for flight search and booking.
class FlightRepository {
  FlightRepository({ApiClient? client})
      : _client = client ?? ApiClient(baseUrl: AppConfig.flightsApiBaseUrl);

  final ApiClient _client;
  final Map<String, _CacheEntry<FlightSearchResponse>> _cache = {};
  static const _cacheTtl = Duration(minutes: 5);

  Future<FlightSearchResponse> searchFlights(
    FlightSearchRequest request, {
    bool forceRefresh = false,
  }) async {
    final cacheKey = jsonEncode(request.toJson());

    if (!forceRefresh) {
      final cached = _cache[cacheKey];
      if (cached != null && DateTime.now().isBefore(cached.expiresAt)) {
        return cached.data;
      }
    }

    final payload = await _client.post(
      '/api/search',
      body: request.toJson(),
      timeout: const Duration(seconds: 30),
    );

    final json = payload is Map<String, dynamic>
        ? payload
        : jsonDecode(payload as String) as Map<String, dynamic>;
    final result = FlightSearchResponse.fromJson(json);

    _cache[cacheKey] = _CacheEntry(data: result, expiresAt: DateTime.now().add(_cacheTtl));
    return result;
  }

  Future<FlightBookingResponse> getBookingOptions(String selector) async {
    final payload = await _client.get(
      '/api/booking/${Uri.encodeComponent(selector)}',
      timeout: const Duration(seconds: 30),
    );

    final json = payload is Map<String, dynamic>
        ? payload
        : jsonDecode(payload as String) as Map<String, dynamic>;
    return FlightBookingResponse.fromJson(json);
  }

  Future<List<Airport>> searchAirports(String query) async {
    if (query.trim().isEmpty) return [];

    try {
      final payload = await _client.get(
        '/api/airports?q=${Uri.encodeQueryComponent(query.trim())}',
        timeout: const Duration(seconds: 10),
      );

      if (payload is! List) return [];
      return payload
          .whereType<Map<String, dynamic>>()
          .map((e) => Airport.fromJson(e))
          .toList();
    } catch (_) {
      return [];
    }
  }

  Future<Airport?> getAirport(String code) async {
    try {
      final payload = await _client.get(
        '/api/airports/${code.toUpperCase()}',
        timeout: const Duration(seconds: 10),
      );
      if (payload is! Map<String, dynamic>) return null;
      return Airport.fromJson(payload);
    } catch (_) {
      return null;
    }
  }

  void clearCache() => _cache.clear();
}

class _CacheEntry<T> {
  final T data;
  final DateTime expiresAt;
  const _CacheEntry({required this.data, required this.expiresAt});
}
