import 'dart:async';

import '../../../core/network/api_client.dart';
import '../../../core/config/app_config.dart';
import '../domain/stay_models.dart';

/// Data source for hotel / accommodation search.
class StayRepository {
  StayRepository({ApiClient? client})
      : _client = client ?? ApiClient(baseUrl: AppConfig.hotelsApiBaseUrl);

  final ApiClient _client;
  final Map<String, _CacheEntry> _searchCache = {};

  static const _searchTtl = Duration(minutes: 5);

  Future<SearchResponse> searchStays(StaySearchRequest request) async {
    final cacheKey = _buildKey(request);

    final cached = _searchCache[cacheKey];
    if (cached != null && DateTime.now().isBefore(cached.expiresAt)) {
      return cached.response;
    }

    final payload = await _client.post(
      '/api/search',
      body: request.toJson(),
      timeout: const Duration(seconds: 30),
    );

    final json = _toMap(payload);
    final response = SearchResponse.fromJson(json);

    _searchCache[cacheKey] = _CacheEntry(
      response: response,
      expiresAt: DateTime.now().add(_searchTtl),
    );
    return response;
  }

  Future<HotelDetail> getHotelDetail(String entityId) async {
    final payload = await _client.get(
      '/api/hotel/$entityId',
      timeout: const Duration(seconds: 30),
    );
    final json = _toMap(payload);
    return HotelDetail.fromJson(json);
  }

  Future<PriceTrendResponse> getPriceTrend({
    required String entityId,
    String? checkin,
    String? checkout,
    int days = 30,
  }) async {
    final params = <String, String>{'days': days.toString()};
    if (checkin != null) params['checkin'] = checkin;
    if (checkout != null) params['checkout'] = checkout;
    final query = Uri(queryParameters: params).query;

    final payload = await _client.get(
      '/api/hotel/$entityId/prices?$query',
    );
    final json = _toMap(payload);
    return PriceTrendResponse.fromJson(json);
  }

  String _buildKey(StaySearchRequest r) => [
        (r.query ?? '').trim().toLowerCase(),
        r.checkin ?? '',
        r.checkout ?? '',
        r.adults,
        r.children,
        r.currency,
      ].join('|');

  Map<String, dynamic> _toMap(dynamic payload) {
    if (payload is Map<String, dynamic>) return payload;
    if (payload is Map) return Map<String, dynamic>.from(payload);
    return {};
  }
}

class _CacheEntry {
  final SearchResponse response;
  final DateTime expiresAt;
  const _CacheEntry({required this.response, required this.expiresAt});
}
