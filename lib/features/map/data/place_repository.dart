
import '../../../core/network/api_client.dart';
import '../../map/domain/map_models.dart';

/// Data source for place search and place details.
///
/// Uses the external scraper API (new) with a legacy API fallback.
class PlaceRepository {
  PlaceRepository({ApiClient? client})
      : _client = client ?? createPlacesClient();

  final ApiClient _client;

  Future<List<PlaceSearchResult>> searchPlaces(
    String query, {
    int offset = 0,
    int limit = 10,
  }) async {
    final payload = await _client.post(
      '/api/v1/search',
      body: {'query': query, 'listings_only': true},
      timeout: const Duration(seconds: 120),
    );

    final json = payload is Map<String, dynamic> ? payload : {};
    final results = json['results'] as List<dynamic>? ?? [];

    return results
        .map((item) => Map<String, dynamic>.from(
            ((item as Map)['listing'] as Map?) ?? item))
        .where((l) => l['name'] != null && l['maps_url'] != null)
        .map(_parseListing)
        .toList(growable: false);
  }

  Future<PlaceSearchResult> fetchPlaceDetails(PlaceSearchResult listing) async {
    final payload = await _client.post(
      '/api/v1/places/details',
      body: {
        'place_id': listing.id,
        'maps_url': listing.mapsUrl,
        'name': listing.name,
      },
      timeout: const Duration(seconds: 60),
    );

    final json = payload is Map<String, dynamic> ? payload : {};
    final result = json['result'] as Map<String, dynamic>?;
    final details = result?['details'] as Map<String, dynamic>?;
    if (details == null) return listing;

    final amenities = details['amenities'] as List<dynamic>? ?? [];
    final aboutSections = <String, List<String>>{};
    for (final group in amenities) {
      final g = Map<String, dynamic>.from(group as Map);
      final title = g['title']?.toString() ?? 'About';
      final items = (g['items'] as List<dynamic>?)
              ?.map((e) => e.toString())
              .where((e) => e.trim().isNotEmpty)
              .toList() ??
          [];
      if (items.isNotEmpty) aboutSections[title] = items;
    }

    final categories = (details['categories'] as List<dynamic>? ?? [])
        .map((e) => e.toString().trim())
        .where((e) => e.isNotEmpty)
        .toList();
    if (categories.isNotEmpty) aboutSections['Categories'] = categories;

    final imageUrls = (details['image_urls'] as List<dynamic>? ?? [])
        .map((e) => e.toString().trim())
        .where((e) => e.isNotEmpty)
        .toList();

    return listing.copyWith(
      id: details['place_id']?.toString() ?? listing.id,
      name: details['name']?.toString() ?? listing.name,
      address: details['address']?.toString() ?? listing.address,
      category: categories.isNotEmpty
          ? categories.first
          : details['category']?.toString() ?? listing.category,
      phone: details['phone']?.toString() ?? listing.phone,
      website: details['website']?.toString() ?? listing.website,
      plusCode: details['plus_code']?.toString() ?? listing.plusCode,
      hours: details['hours']?.toString() ?? listing.hours,
      imageUrl: imageUrls.isNotEmpty ? imageUrls.first : listing.imageUrl,
      imageUrls: imageUrls.isNotEmpty ? imageUrls : listing.imageUrls,
      mapsUrl: details['maps_url']?.toString() ?? listing.mapsUrl,
      rating: _toDouble(details['rating']) ?? listing.rating,
      latitude: _toDouble(details['latitude']) ?? listing.latitude,
      longitude: _toDouble(details['longitude']) ?? listing.longitude,
      aboutSections:
          aboutSections.isNotEmpty ? aboutSections : listing.aboutSections,
    );
  }

  PlaceSearchResult _parseListing(Map<String, dynamic> l) => PlaceSearchResult(
        id: l['place_id']?.toString(),
        name: l['name']?.toString() ?? 'Unnamed place',
        address: l['address']?.toString() ?? 'Address unavailable',
        category: l['category']?.toString(),
        imageUrl: l['image_url']?.toString(),
        rating: _toDouble(l['rating']),
        latitude: _toDouble(l['latitude']),
        longitude: _toDouble(l['longitude']),
        hours: l['hours_status']?.toString(),
        phone: l['phone']?.toString(),
        mapsUrl: l['maps_url']?.toString(),
      );

  double? _toDouble(dynamic v) => (v as num?)?.toDouble();
}
