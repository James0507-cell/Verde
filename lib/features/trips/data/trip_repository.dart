
import '../../../core/services/supabase_service.dart';
import '../domain/trip_collaboration_models.dart';
import '../domain/safety_score.dart';

/// Data source for Trips stored in Supabase.
class TripRepository {
  TripRepository({
    required SupabaseService supabase,
  }) : _supabase = supabase;

  final SupabaseService _supabase;

  static const _table = 'trips';

  Future<List<Map<String, dynamic>>> fetchUserTrips(String userId) async {
    final data = await _supabase
        .from(_table)
        .select()
        .or('user_id.eq.$userId, collaborators.cs.{$userId}')
        .order('created_at', ascending: false);

    return _toList(data);
  }

  Future<List<Map<String, dynamic>>> fetchPublicTrips({int limit = 20}) async {
    final data = await _supabase
        .from(_table)
        .select()
        .eq('is_public', true)
        .order('created_at', ascending: false)
        .limit(limit);

    return _toList(data);
  }

  Future<Map<String, dynamic>?> fetchTripById(String tripId) async {
    final data = await _supabase
        .from(_table)
        .select()
        .eq('id', tripId)
        .maybeSingle();

    if (data == null) return null;
    return Map<String, dynamic>.from(data);
  }

  Future<void> createTrip(Map<String, dynamic> trip) async {
    await _supabase.from(_table).insert(trip);
  }

  Future<void> updateTrip(String id, Map<String, dynamic> updates) async {
    await _supabase.from(_table).update(updates).eq('id', id);
  }

  Future<void> deleteTrip(String id) async {
    await _supabase.from(_table).delete().eq('id', id);
  }

  // ── Itinerary items ────────────────────────────────────────────────────

  Future<List<Map<String, dynamic>>> fetchTripActivities(String tripId) async {
    final data = await _supabase
        .from('trip_activities')
        .select()
        .eq('trip_id', tripId)
        .order('start_time', ascending: true);

    return _toList(data);
  }

  Future<void> addActivity(Map<String, dynamic> activity) async {
    await _supabase.from('trip_activities').insert(activity);
  }

  Future<void> updateActivity(String id, Map<String, dynamic> updates) async {
    await _supabase.from('trip_activities').update(updates).eq('id', id);
  }

  Future<void> deleteActivity(String id) async {
    await _supabase.from('trip_activities').delete().eq('id', id);
  }

  // ── Accommodations ─────────────────────────────────────────────────────

  Future<List<Map<String, dynamic>>> fetchTripAccommodations(String tripId) async {
    final data = await _supabase
        .from('trip_accommodations')
        .select()
        .eq('trip_id', tripId);

    return _toList(data);
  }

  Future<void> addAccommodation(Map<String, dynamic> accommodation) async {
    await _supabase.from('trip_accommodations').insert(accommodation);
  }

  // ── Transport ──────────────────────────────────────────────────────────

  Future<List<Map<String, dynamic>>> fetchTripTransports(String tripId) async {
    final data = await _supabase
        .from('trip_transport')
        .select()
        .eq('trip_id', tripId);

    return _toList(data);
  }

  Future<void> addTransport(Map<String, dynamic> transport) async {
    await _supabase.from('trip_transport').insert(transport);
  }

  // ── Collaboration ──────────────────────────────────────────────────────

  Future<List<TripCollaborator>> fetchCollaborators(String tripId) async {
    final data = await _supabase
        .from('trip_collaborators')
        .select()
        .eq('trip_id', tripId);
    return data
        .whereType<Map>()
        .map((m) => TripCollaborator.fromJson(Map<String, dynamic>.from(m)))
        .toList();
  }

  Future<void> addCollaborator(Map<String, dynamic> collaborator) async {
    await _supabase.from('trip_collaborators').insert(collaborator);
  }

  Future<void> removeCollaborator(String tripId, String userId) async {
    await _supabase
        .from('trip_collaborators')
        .delete()
        .eq('trip_id', tripId)
        .eq('user_id', userId);
  }

  // ── Safety scores ──────────────────────────────────────────────────────

  Future<SafetyScore?> fetchSafetyScore(String placeId) async {
    final data = await _supabase
        .from('safety_scores')
        .select()
        .eq('place_id', placeId)
        .maybeSingle();

    if (data == null) return null;
    return SafetyScore.fromJson(Map<String, dynamic>.from(data));
  }

  // ── Helpers ───────────────────────────────────────────────────────────

  List<Map<String, dynamic>> _toList(dynamic data) {
    if (data is! List) return [];
    return data.map((e) => Map<String, dynamic>.from(e)).toList();
  }
}
