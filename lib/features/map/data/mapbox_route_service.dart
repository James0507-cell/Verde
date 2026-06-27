import 'dart:async';
import 'dart:convert';

import 'package:flutter/services.dart';

import '../../../core/config/app_config.dart';
import '../../map/domain/map_models.dart';

/// Mapbox directions API client.
class MapboxRouteService {
  Future<NavigationRouteResponse> fetchRouteBetweenPoints({
    required double originLatitude,
    required double originLongitude,
    required double destinationLatitude,
    required double destinationLongitude,
    required RouteTravelMode mode,
  }) async {
    final uri = Uri.parse(
      'https://api.mapbox.com/directions/v5/mapbox/${mode.profile}/'
      '$originLongitude,$originLatitude;'
      '$destinationLongitude,$destinationLatitude',
    ).replace(queryParameters: {
      'alternatives': 'true',
      'geometries': 'geojson',
      'overview': 'full',
      'steps': 'true',
      'banner_instructions': 'true',
      'voice_instructions': 'false',
      if (mode.usesTrafficTiming) 'depart_at': 'now',
      'access_token': AppConfig.mapboxAccessToken,
    });

    final response = await NetworkAssetBundle(uri).load(uri.toString());
    final payload = utf8.decode(response.buffer.asUint8List());
    final json = jsonDecode(payload) as Map<String, dynamic>;

    final routes = json['routes'] as List<dynamic>? ?? [];
    if (routes.isEmpty) {
      throw RouteException(
        json['message'] as String? ?? 'No route found.',
        code: json['code'] as String?,
      );
    }

    final options = <RouteOption>[];
    for (var i = 0; i < routes.length; i++) {
      final route = routes[i] as Map<String, dynamic>;
      final geometry = route['geometry'];
      if (geometry is! Map) continue;

      final coords = (geometry['coordinates'] as List<dynamic>? ?? [])
          .whereType<List>()
          .where((c) => c.length >= 2)
          .map((c) => MapPlace(
                latitude: (c[1] as num).toDouble(),
                longitude: (c[0] as num).toDouble(),
              ))
          .toList();
      if (coords.length < 2) continue;

      final routeGeoJson = jsonEncode({
        'type': 'FeatureCollection',
        'features': [
          {'type': 'Feature', 'properties': {}, 'geometry': geometry},
        ],
      });

      final legs = route['legs'] as List<dynamic>? ?? [];
      final firstLeg =
          legs.isNotEmpty ? legs.first as Map<String, dynamic> : null;
      final rawSteps = firstLeg?['steps'] as List<dynamic>? ?? [];
      final steps = rawSteps
          .whereType<Map>()
          .map((s) => RouteStep.fromJson(Map<String, dynamic>.from(s)))
          .where((s) => s.instruction.isNotEmpty)
          .toList();

      final origin = MapPlace(latitude: originLatitude, longitude: originLongitude);

      options.add(RouteOption(
        index: i,
        geoJson: routeGeoJson,
        cameraPoints: [origin, ...coords],
        distanceMeters: (route['distance'] as num?)?.toDouble(),
        durationSeconds: (route['duration'] as num?)?.toDouble(),
        nextInstruction: steps.isEmpty ? null : steps.first.instruction,
        steps: steps,
      ));
    }

    if (options.isEmpty) {
      throw const RouteException('Route geometry is unavailable.');
    }
    return NavigationRouteResponse(options: options);
  }
}
