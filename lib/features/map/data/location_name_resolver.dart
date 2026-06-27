import 'dart:math' as math;
import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:geolocator/geolocator.dart' as geo;
import 'package:mapbox_maps_flutter/mapbox_maps_flutter.dart';

import '../../../core/config/app_config.dart';
import '../../../core/services/supabase_service.dart';
import '../../map/domain/map_models.dart';

/// Resolves human-readable place names from map coordinates.
///
/// Uses multiple strategies in order of preference:
/// 1. Mapbox rendered POI features on the current viewport
/// 2. Local cached places in the Supabase 'places' table
/// 3. Mapbox reverse-geocoding API
class LocationNameResolver {
  LocationNameResolver({required SupabaseService supabase})
      : _supabase = supabase;

  static const fallbackPlaceName = 'Pinned location';
  static const resolvingPlaceName = 'Finding nearby place...';
  static const _nearbyRadiusMeters = 100.0;
  static const _tapQueryRadiusPixels = 28.0;

  final SupabaseService _supabase;
  final Map<String, PlaceSearchResult> _cache = {};
  final Map<String, Future<PlaceSearchResult>> _pendingRequests = {};

  Future<PlaceSearchResult?> resolveRenderedFeature({
    required MapboxMap mapboxMap,
    required ScreenCoordinate touchPosition,
    required double requestedLatitude,
    required double requestedLongitude,
  }) async {
    final geometry = RenderedQueryGeometry.fromScreenBox(
      ScreenBox(
        min: ScreenCoordinate(
          x: touchPosition.x - _tapQueryRadiusPixels,
          y: touchPosition.y - _tapQueryRadiusPixels,
        ),
        max: ScreenCoordinate(
          x: touchPosition.x + _tapQueryRadiusPixels,
          y: touchPosition.y + _tapQueryRadiusPixels,
        ),
      ),
    );

    try {
      final poiFeatures = await mapboxMap.queryRenderedFeaturesForFeatureset(
        featureset: StandardPOIs(),
        geometry: geometry,
      );
      final poiResult = _buildPoiResult(poiFeatures);
      if (poiResult != null) {
        _cacheResult(poiResult, requestedLatitude, requestedLongitude);
        return poiResult;
      }

      final labelFeatures = await mapboxMap.queryRenderedFeaturesForFeatureset(
        featureset: StandardPlaceLabels(),
        geometry: geometry,
      );
      final labelResult = _buildPlaceLabelResult(labelFeatures);
      if (labelResult != null) {
        _cacheResult(labelResult, requestedLatitude, requestedLongitude);
      }
      return labelResult;
    } catch (_) {
      return null;
    }
  }

  Future<PlaceSearchResult> resolvePinnedLocation({
    required double latitude,
    required double longitude,
  }) async {
    final cacheKey = _key(latitude, longitude);
    final cached = _cache[cacheKey];
    if (cached != null) return cached;

    final pending = _pendingRequests[cacheKey];
    if (pending != null) return pending;

    final request = _fallbackResolve(latitude: latitude, longitude: longitude);
    _pendingRequests[cacheKey] = request;
    try {
      return await request;
    } finally {
      _pendingRequests.remove(cacheKey);
    }
  }

  Future<PlaceSearchResult> _fallbackResolve({
    required double latitude,
    required double longitude,
  }) async {
    final cacheKey = _key(latitude, longitude);
    final nearby = await _findNearbyLocalPlace(latitude, longitude);
    if (nearby != null) {
      final resolved = nearby.copyWith(latitude: latitude, longitude: longitude);
      _cacheResult(resolved, latitude, longitude);
      return resolved;
    }

    final mapboxName = await _reverseGeocode(latitude, longitude);
    final resolved = PlaceSearchResult(
      id: 'pinned-$cacheKey',
      name: mapboxName ?? fallbackPlaceName,
      latitude: latitude,
      longitude: longitude,
      address: 'Custom pinned location',
    );
    _cacheResult(resolved, latitude, longitude);
    return resolved;
  }

  Future<PlaceSearchResult?> _findNearbyLocalPlace(
    double lat,
    double lng,
  ) async {
    try {
      final latDelta = _nearbyRadiusMeters / 111320;
      final lngScale = math.cos(lat * math.pi / 180).abs();
      final lngDelta =
          _nearbyRadiusMeters / (111320 * math.max(lngScale, 0.01));

      final results = await _supabase
          .from('places')
          .select()
          .gt('latitude', lat - latDelta)
          .lt('latitude', lat + latDelta)
          .gt('longitude', lng - lngDelta)
          .lt('longitude', lng + lngDelta);

      if (results.isEmpty) return null;

      final candidates = (results as List)
          .map((r) => PlaceSearchResult.fromJson(Map<String, dynamic>.from(r)))
          .where((p) => p.latitude != null && p.longitude != null)
          .map((p) => (
                place: p,
                distance: geo.Geolocator.distanceBetween(
                    lat, lng, p.latitude!, p.longitude!),
              ))
          .where((c) => c.distance <= _nearbyRadiusMeters)
          .toList(growable: false);

      if (candidates.isEmpty) return null;
      candidates.sort((a, b) => a.distance.compareTo(b.distance));
      return candidates.first.place;
    } catch (_) {
      return null;
    }
  }

  Future<String?> _reverseGeocode(double lat, double lng) async {
    try {
      final uri = Uri.parse(
        'https://api.mapbox.com/geocoding/v5/mapbox.places/$lng,$lat.json',
      ).replace(queryParameters: {
        'access_token': AppConfig.mapboxAccessToken,
        'limit': '1',
        'types': 'poi,address,neighborhood,locality,place',
      });

      final response = await NetworkAssetBundle(uri).load(uri.toString());
      final payload = utf8.decode(response.buffer.asUint8List());
      final json = jsonDecode(payload) as Map<String, dynamic>;
      final features = json['features'] as List<dynamic>? ?? [];
      if (features.isEmpty) return null;

      final feature = features.first as Map<String, dynamic>;
      return _meaningfulText(feature['place_name']) ??
          _meaningfulText(feature['text']) ??
          _contextName(feature['context']);
    } catch (_) {
      return null;
    }
  }

  String? _contextName(dynamic context) {
    if (context is! List) return null;
    final parts = context
        .whereType<Map>()
        .map((m) => _meaningfulText(m['text']))
        .whereType<String>()
        .take(2)
        .toList();
    return parts.isEmpty ? null : parts.join(', ');
  }

  String? _meaningfulText(dynamic v) {
    if (v is! String) return null;
    final t = v.trim();
    if (t.isEmpty || RegExp(r'^-?\d+(\.\d+)?\s*,\s*-?\d+(\.\d+)?$').hasMatch(t)) {
      return null;
    }
    return t;
  }

  PlaceSearchResult? _buildPoiResult(List<FeaturesetFeature> features) {
    for (final f in features) {
      final typed = TypedFeaturesetFeature<StandardPOIs>.fromFeaturesetFeature(f);
      final coords = _extractCoords(f.geometry);
      final name = _meaningfulText(typed.name);
      if (coords == null || name == null) continue;
      return PlaceSearchResult(
        id: 'poi-${coords.$1.toStringAsFixed(6)}-${coords.$2.toStringAsFixed(6)}',
        name: name,
        latitude: coords.$2,
        longitude: coords.$1,
        address: _meaningfulText(typed.group) ?? _meaningfulText(typed.category),
        category: _meaningfulText(typed.category) ?? _meaningfulText(typed.group),
      );
    }
    return null;
  }

  PlaceSearchResult? _buildPlaceLabelResult(List<FeaturesetFeature> features) {
    for (final f in features) {
      final typed =
          TypedFeaturesetFeature<StandardPlaceLabels>.fromFeaturesetFeature(f);
      final coords = _extractCoords(f.geometry);
      final name = _meaningfulText(typed.name);
      if (coords == null || name == null) continue;
      return PlaceSearchResult(
        id: 'label-${coords.$1.toStringAsFixed(6)}-${coords.$2.toStringAsFixed(6)}',
        name: name,
        latitude: coords.$2,
        longitude: coords.$1,
        address: _meaningfulText(typed.category),
        category: _meaningfulText(typed.category),
      );
    }
    return null;
  }

  (double, double)? _extractCoords(Map<String?, Object?> geometry) {
    final coords = geometry['coordinates'];
    if (coords is! List || coords.length < 2) return null;
    final lng = _toDouble(coords[0]);
    final lat = _toDouble(coords[1]);
    if (lng == null || lat == null) return null;
    return (lng, lat);
  }

  double? _toDouble(dynamic v) => v is num ? v.toDouble() : double.tryParse(v?.toString() ?? '');

  void _cacheResult(PlaceSearchResult p, double lat, double lng) {
    _cache[_key(lat, lng)] = p;
    if (p.latitude != null && p.longitude != null) {
      _cache[_key(p.latitude!, p.longitude!)] = p;
    }
  }

  String _key(double lat, double lng) =>
      '${lat.toStringAsFixed(5)},${lng.toStringAsFixed(5)}';
}
