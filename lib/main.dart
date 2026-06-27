import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app/app.dart';
import 'core/config/env_config.dart';
import 'features/notifications/data/push_notification_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await EnvConfig.initialize();
  await _initializePushNotifications();

  runApp(
    const ProviderScope(
      child: VerdeApp(),
    ),
  );
}

Future<void> _initializePushNotifications() async {
  final apiKey = dotenv.env['FIREBASE_API_KEY'];
  final appId = dotenv.env['FIREBASE_APP_ID'];
  final projectId = dotenv.env['FIREBASE_PROJECT_ID'];

  if (apiKey == null || appId == null || projectId == null) {
    debugPrint(
      'Firebase not configured - push notifications disabled. '
      'Set FIREBASE_API_KEY, FIREBASE_APP_ID, and FIREBASE_PROJECT_ID in .env',
    );
    return;
  }

  try {
    await Firebase.initializeApp(
      options: FirebaseOptions(
        apiKey: apiKey,
        appId: appId,
        messagingSenderId:
            dotenv.env['FIREBASE_MESSAGING_SENDER_ID'] ?? '',
        projectId: projectId,
        iosBundleId: dotenv.env['FIREBASE_IOS_BUNDLE_ID'],
      ),
    );

    final pushService = PushNotificationService();
    await pushService.initialize();

    pushService.onReviewTapped = (reviewId) {
      debugPrint('Review notification tapped: $reviewId');
    };

    pushService.onSosTapped = (message) {
      debugPrint('SOS notification tapped: ${message.data}');
    };

    pushService.onMessageReceived = (message) {
      final type = message.data['type'];
      debugPrint('Push message received: type=$type');
    };
  } catch (e) {
    debugPrint('Failed to initialize Firebase: $e');
  }
}
