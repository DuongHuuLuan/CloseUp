import 'package:flutter_local_notifications/flutter_local_notifications.dart';

class NotificationPlatform {
  static const channelId = 'notification_channel';
  static const channelName = 'Notification Service';
  static const channelIcon = 'launch_background';
  static const channelDescription = 'Channel cho dịch vụ thông báo';

  static final FlutterLocalNotificationsPlugin plugin =
      FlutterLocalNotificationsPlugin();

  static Future<void> init() async {
    const android = AndroidInitializationSettings(channelIcon);
    const settings = InitializationSettings(android: android);
    await plugin.initialize(settings);
  }

  static Future<void> show({
    required String sender,
    required String content,
  }) async {
    final androidDetails = AndroidNotificationDetails(
      channelId,
      channelName,
      channelDescription: channelDescription,
      importance: Importance.high,
      priority: Priority.high,
      playSound: true,
      enableVibration: true,
    );

    final id = DateTime.now().millisecondsSinceEpoch ~/ 1000;
    final details = NotificationDetails(android: androidDetails);

    await plugin.show(id, sender, content, details);
  }
}
