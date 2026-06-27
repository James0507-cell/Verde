import 'dart:async';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

import '../../../core/services/supabase_service.dart';

/// Manages Firebase Cloud Messaging (push notification) setup and lifecycle.
class PushNotificationService {
  PushNotificationService._();

  static final PushNotificationService _instance = PushNotificationService._();
  factory PushNotificationService() => _instance;

  final FirebaseMessaging _messaging = FirebaseMessaging.instance;
  final FlutterLocalNotificationsPlugin _localNotifications =
      FlutterLocalNotificationsPlugin();

  void Function(String reviewId)? onReviewTapped;
  void Function(RemoteMessage message)? onSosTapped;
  void Function(RemoteMessage message)? onMessageReceived;

  String? _deviceToken;
  String? get deviceToken => _deviceToken;

  Future<void> initialize() async {
    await _requestPermissions();

    _deviceToken = await _messaging.getToken();
    debugPrint('FCM Token: $_deviceToken');

    const androidSettings =
        AndroidInitializationSettings('@mipmap/ic_launcher');
    const iosSettings = DarwinInitializationSettings(
      requestAlertPermission: true,
      requestBadgePermission: true,
      requestSoundPermission: true,
    );
    await _localNotifications.initialize(
      const InitializationSettings(android: androidSettings, iOS: iosSettings),
      onDidReceiveNotificationResponse: _onLocalNotificationTap,
    );

    FirebaseMessaging.onMessage.listen(_onForegroundMessage);
    FirebaseMessaging.onMessageOpenedApp.listen(_onNotificationOpenedApp);

    final initialMessage = await _messaging.getInitialMessage();
    if (initialMessage != null) {
      _handleNotificationTap(initialMessage);
    }

    _messaging.onTokenRefresh.listen((token) {
      _deviceToken = token;
      debugPrint('FCM Token refreshed: $token');
    });
  }

  Future<void> _requestPermissions() async {
    final settings = await _messaging.requestPermission(
      alert: true,
      badge: true,
      sound: true,
      announcement: true,
    );
    debugPrint('FCM permission: ${settings.authorizationStatus}');
  }

  void _onForegroundMessage(RemoteMessage message) {
    _showLocalNotification(message);
    onMessageReceived?.call(message);
  }

  void _onNotificationOpenedApp(RemoteMessage message) {
    _handleNotificationTap(message);
  }

  void _onLocalNotificationTap(NotificationResponse response) {
    if (response.payload != null) {
      debugPrint('Local notification tapped: ${response.payload}');
    }
  }

  void _handleNotificationTap(RemoteMessage message) {
    final data = message.data;
    final type = data['type'];

    if (type == 'sos_alert') {
      onSosTapped?.call(message);
    } else {
      final reviewId = data['review_id'];
      if (reviewId != null) onReviewTapped?.call(reviewId);
    }
  }

  void _showLocalNotification(RemoteMessage message) {
    final notification = message.notification;
    if (notification == null) return;

    final androidDetails = AndroidNotificationDetails(
      'verde_notifications',
      'Verde Notifications',
      channelDescription: 'Safety alerts and travel notifications',
      importance: Importance.high,
      priority: Priority.high,
    );
    const iosDetails = DarwinNotificationDetails();

    _localNotifications.show(
      notification.hashCode,
      notification.title,
      notification.body,
      NotificationDetails(android: androidDetails, iOS: iosDetails),
      payload: message.data['review_id'] ?? message.data['type'],
    );
  }

  Future<void> saveDeviceTokenToServer(SupabaseService supabase) async {
    if (_deviceToken == null) return;
    try {
      await supabase.from('device_tokens').upsert({
        'user_id': supabase.currentUser?.id,
        'token': _deviceToken,
        'platform':
            defaultTargetPlatform == TargetPlatform.iOS ? 'ios' : 'android',
      });
    } catch (e) {
      debugPrint('Failed to save device token: $e');
    }
  }

  void dispose() {
    _messaging.deleteToken();
  }
}
