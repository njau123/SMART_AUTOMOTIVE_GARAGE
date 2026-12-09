import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart' show kIsWeb;

class WebNotificationService {
  static Future<void> initialize() async {
    if (!kIsWeb) return;

    FirebaseMessaging messaging = FirebaseMessaging.instance;

    NotificationSettings settings = await messaging.requestPermission(
      alert: true,
      badge: true,
      sound: true,
    );

    if (settings.authorizationStatus == AuthorizationStatus.authorized) {
      print('✅ Mtumiaji amekubali notifications za browser.');
      
      String? token = await messaging.getToken(
        vapidKey: "BORO3-YlC8YFX9zVgZ0ddF-8O1FxbN9Q_0TnKUZNtcM2wvAFjEMwjKlufM5dwI7uc6tafGW8aZjV9ra2iLKueU0"
      );
      print("🔑 FCM Token ya Browser: $token");
      
      FirebaseMessaging.onMessage.listen((RemoteMessage message) {
        print('🔔 Ujumbe umepokewa kwenye browser: ${message.notification?.title}');
        print('📝 Body: ${message.notification?.body}');
      });
    } else {
      print('❌ Mtumiaji amekataa notifications.');
    }
  }
}
