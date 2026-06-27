import 'dart:async';


import '../../../core/services/supabase_service.dart';
import '../domain/app_notification.dart';

/// Data source for in-app notifications stored in Supabase.
class NotificationRepository {
  NotificationRepository({required SupabaseService supabase})
      : _supabase = supabase;

  final SupabaseService _supabase;
  StreamSubscription? _realtimeSubscription;

  final StreamController<AppNotification> _notificationController =
      StreamController<AppNotification>.broadcast();
  Stream<AppNotification> get onNotification => _notificationController.stream;

  Future<List<AppNotification>> fetchNotifications({int limit = 50}) async {
    final userId = _supabase.currentUser?.id;
    if (userId == null) return [];

    final response = await _supabase
        .from('notifications')
        .select()
        .eq('user_id', userId)
        .order('created_at', ascending: false)
        .limit(limit);

    final data = response;
    return data
        .whereType<Map>()
        .map((m) => AppNotification.fromJson(Map<String, dynamic>.from(m)))
        .toList();
  }

  Future<int> getUnreadCount() async {
    final userId = _supabase.currentUser?.id;
    if (userId == null) return 0;

    final response = await _supabase
        .from('notifications')
        .select('id')
        .eq('user_id', userId)
        .eq('is_read', false);

    final data = response;
    return data.length;
  }

  Future<void> markAsRead(String notificationId) async {
    await _supabase
        .from('notifications')
        .update({'is_read': true})
        .eq('id', notificationId);
  }

  Future<void> markAllAsRead() async {
    final userId = _supabase.currentUser?.id;
    if (userId == null) return;

    await _supabase
        .from('notifications')
        .update({'is_read': true})
        .eq('user_id', userId)
        .eq('is_read', false);
  }

  Future<void> deleteNotification(String id) async {
    await _supabase.from('notifications').delete().eq('id', id);
  }

  void subscribeToRealtime() {
    _realtimeSubscription?.cancel();
    // Simplified polling approach instead of Postgres changes subscription
    // This avoids API compatibility issues with different gotrue versions
    _realtimeSubscription = Stream.periodic(
      const Duration(seconds: 30),
      (_) => null, // Just trigger a manual refresh
    ).listen((_) async {
      try {
        final notifications = await fetchNotifications(limit: 5);
        for (final notification in notifications) {
          if (!notification.isRead) {
            _notificationController.add(notification);
          }
        }
      } catch (_) {}
    });
  }

  void unsubscribeFromRealtime() {
    _realtimeSubscription?.cancel();
    _realtimeSubscription = null;
  }

  void dispose() {
    _realtimeSubscription?.cancel();
    _notificationController.close();
  }
}
