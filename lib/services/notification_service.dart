import 'package:flutter_local_notifications/flutter_local_notifications.dart';

class NotificationService {
  NotificationService._();

  static final instance = NotificationService._();
  final _plugin = FlutterLocalNotificationsPlugin();

  Future<void> init() async {
    const android = AndroidInitializationSettings('@mipmap/ic_launcher');
    const settings = InitializationSettings(android: android);
    await _plugin.initialize(settings);
  }

  Future<void> showChecklistReminder() {
    const android = AndroidNotificationDetails(
      'daily_ops',
      'Daily operating reminders',
      channelDescription: 'Offline reminders for Tahoor Health OS',
      importance: Importance.defaultImportance,
      priority: Priority.defaultPriority,
    );
    return _plugin.show(
      100,
      'Daily operating system',
      'Log sleep, protein, training, water, energy, and notes.',
      const NotificationDetails(android: android),
    );
  }
}
