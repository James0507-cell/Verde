
import '../../../core/services/supabase_service.dart';
import '../domain/review_model.dart';

/// Data source for safety reviews stored in Supabase.
class ReviewRepository {
  ReviewRepository({required SupabaseService supabase})
      : _supabase = supabase;

  final SupabaseService _supabase;

  static const _table = 'reviews';

  Future<List<ReviewModel>> fetchReviewsByPlace(String placeId) async {
    final data = await _supabase
        .from(_table)
        .select()
        .eq('place_id', placeId)
        .order('created_at', ascending: false);

    return _parseList(data);
  }

  Future<List<ReviewModel>> fetchRecentReviews({int limit = 20}) async {
    final data = await _supabase
        .from(_table)
        .select()
        .order('created_at', ascending: false)
        .limit(limit);

    return _parseList(data);
  }

  Future<List<ReviewModel>> fetchUserReviews(String userId) async {
    final data = await _supabase
        .from(_table)
        .select()
        .eq('user_id', userId)
        .order('created_at', ascending: false);

    return _parseList(data);
  }

  Future<ReviewModel?> fetchReviewById(String reviewId) async {
    final data = await _supabase
        .from(_table)
        .select()
        .eq('id', reviewId)
        .maybeSingle();

    if (data == null) return null;
    return ReviewModel.fromJson(Map<String, dynamic>.from(data));
  }

  Future<void> createReview(Map<String, dynamic> review) async {
    await _supabase.from(_table).insert(review);
  }

  Future<void> updateReview(String id, Map<String, dynamic> updates) async {
    await _supabase.from(_table).update(updates).eq('id', id);
  }

  Future<void> deleteReview(String id) async {
    await _supabase.from(_table).delete().eq('id', id);
  }

  Future<void> addVerification(String reviewId, String userId) async {
    await _supabase.from('review_verifications').insert({
      'review_id': reviewId,
      'user_id': userId,
    });
  }

  List<ReviewModel> _parseList(dynamic data) {
    if (data is! List) return [];
    return data
        .whereType<Map>()
        .map((m) => ReviewModel.fromJson(Map<String, dynamic>.from(m)))
        .toList();
  }
}
