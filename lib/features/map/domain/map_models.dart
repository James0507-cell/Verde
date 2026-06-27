
/// Data models for map places, navigation, and POIs.

class PlaceSearchResult {
  final String? id;
  final String name;
  final String? address;
  final String? category;
  final String? imageUrl;
  final List<String> imageUrls;
  final double? rating;
  final double? latitude;
  final double? longitude;
  final String? hours;
  final String? phone;
  final String? website;
  final String? plusCode;
  final String? mapsUrl;
  final Map<String, List<String>> aboutSections;

  const PlaceSearchResult({
    this.id,
    required this.name,
    this.address,
    this.category,
    this.imageUrl,
    this.imageUrls = const [],
    this.rating,
    this.latitude,
    this.longitude,
    this.hours,
    this.phone,
    this.website,
    this.plusCode,
    this.mapsUrl,
    this.aboutSections = const {},
  });

  String get mapKey => id ?? name;
  String get categoryOrFallback => category ?? 'Place';
  String get phoneOrFallback => phone ?? '';
  String get websiteOrFallback => website ?? '';
  String get hoursOrFallback => hours ?? '';

  PlaceSearchResult copyWith({
    String? id,
    String? name,
    String? address,
    String? category,
    String? imageUrl,
    List<String>? imageUrls,
    double? rating,
    double? latitude,
    double? longitude,
    String? hours,
    String? phone,
    String? website,
    String? plusCode,
    String? mapsUrl,
    Map<String, List<String>>? aboutSections,
  }) =>
      PlaceSearchResult(
        id: id ?? this.id,
        name: name ?? this.name,
        address: address ?? this.address,
        category: category ?? this.category,
        imageUrl: imageUrl ?? this.imageUrl,
        imageUrls: imageUrls ?? this.imageUrls,
        rating: rating ?? this.rating,
        latitude: latitude ?? this.latitude,
        longitude: longitude ?? this.longitude,
        hours: hours ?? this.hours,
        phone: phone ?? this.phone,
        website: website ?? this.website,
        plusCode: plusCode ?? this.plusCode,
        mapsUrl: mapsUrl ?? this.mapsUrl,
        aboutSections: aboutSections ?? this.aboutSections,
      );

  factory PlaceSearchResult.fromJson(Map<String, dynamic> json) =>
      PlaceSearchResult(
        id: json['id']?.toString(),
        name: json['name']?.toString() ?? 'Unnamed',
        address: json['address']?.toString(),
        category: json['category']?.toString(),
        imageUrl: json['image_url']?.toString(),
        rating: (json['rating'] as num?)?.toDouble(),
        latitude: (json['latitude'] as num?)?.toDouble(),
        longitude: (json['longitude'] as num?)?.toDouble(),
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'address': address,
        'category': category,
        'image_url': imageUrl,
        'rating': rating,
        'latitude': latitude,
        'longitude': longitude,
      };
}

enum RouteTravelMode {
  driving,
  walking,
  cycling,
  drivingTraffic;

  String get profile {
    return switch (this) {
      RouteTravelMode.driving => 'driving',
      RouteTravelMode.drivingTraffic => 'driving-traffic',
      RouteTravelMode.walking => 'walking',
      RouteTravelMode.cycling => 'cycling',
    };
  }

  bool get usesTrafficTiming => this == RouteTravelMode.drivingTraffic;
}

class RouteStep {
  final String instruction;
  final String? modifier;

  const RouteStep({required this.instruction, this.modifier});

  factory RouteStep.fromJson(Map<String, dynamic> json) {
    final maneuver = json['maneuver'] as Map<String, dynamic>?;
    return RouteStep(
      instruction: json['bannerInstructions']?.toString() ??
          json['instruction']?.toString() ??
          maneuver?['instruction']?.toString() ??
          '',
      modifier: maneuver?['modifier']?.toString(),
    );
  }
}

class RouteOption {
  final int index;
  final String geoJson;
  final List<MapPlace> cameraPoints;
  final double? distanceMeters;
  final double? durationSeconds;
  final String? nextInstruction;
  final List<RouteStep> steps;

  const RouteOption({
    required this.index,
    required this.geoJson,
    required this.cameraPoints,
    this.distanceMeters,
    this.durationSeconds,
    this.nextInstruction,
    this.steps = const [],
  });

  String get formattedDuration {
    if (durationSeconds == null) return '';
    final hours = durationSeconds! ~/ 3600;
    final minutes = (durationSeconds! % 3600) ~/ 60;
    if (hours > 0) return '${hours}h ${minutes}min';
    return '${minutes}min';
  }

  String get formattedDistance {
    if (distanceMeters == null) return '';
    if (distanceMeters! >= 1000) {
      return '${(distanceMeters! / 1000).toStringAsFixed(1)} km';
    }
    return '${distanceMeters!.toInt()} m';
  }
}

class NavigationRouteResponse {
  final List<RouteOption> options;

  const NavigationRouteResponse({required this.options});

  RouteOption? get primary => options.isNotEmpty ? options.first : null;
}

class RouteException implements Exception {
  final String message;
  final String? code;

  const RouteException(this.message, {this.code});

  @override
  String toString() => 'RouteException: $message';
}

/// Simple lat/lng point that doesn't depend on mapbox types.
class MapPlace {
  final double latitude;
  final double longitude;
  const MapPlace({required this.latitude, required this.longitude});
}
