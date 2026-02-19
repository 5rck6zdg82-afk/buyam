import 'package:firebase_messaging/firebase_messaging.dart';

class PushNotificationService {
  PushNotificationService(this._messaging);

  final FirebaseMessaging _messaging;

  Future<String?> getToken() => _messaging.getToken();

  Future<NotificationSettings> requestPermission() => _messaging.requestPermission();
}
