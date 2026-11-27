import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:timezone/data/latest_all.dart' as tzdata;
import 'package:timezone/timezone.dart' as tz;

class PlannedReminder {
  const PlannedReminder({
    required this.id,
    required this.title,
    required this.body,
    required this.time,
    this.weekly = false,
  });

  final int id;
  final String title;
  final String body;
  final DateTime time;
  final bool weekly;
}

class NotificationService {
  final _plugin = FlutterLocalNotificationsPlugin();
  bool _ready = false;
  String _lastSignature = '';

  static const _channelId = 'campuslife_reminders';

  Future<void> init({required String channelName, required String channelDescription}) async {
    if (_ready) return;
    try {
      tzdata.initializeTimeZones();
      final zone = await FlutterTimezone.getLocalTimezone();
      tz.setLocalLocation(tz.getLocation(zone.identifier));
    } on Object catch (error) {
      debugPrint('Timezone fallback to UTC: $error');
    }
    await _plugin.initialize(
      settings: const InitializationSettings(android: AndroidInitializationSettings('@mipmap/ic_launcher')),
    );
    await _plugin
        .resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>()
        ?.createNotificationChannel(
          AndroidNotificationChannel(
            _channelId,
            channelName,
            description: channelDescription,
            importance: Importance.high,
          ),
        );
    _ready = true;
  }

  Future<bool> requestPermission() async {
    final android = _plugin.resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>();
    return await android?.requestNotificationsPermission() ?? false;
  }

  Future<void> sync(List<PlannedReminder> reminders, {required String channelName}) async {
    if (!_ready) return;
    final signature = reminders.map((r) => '${r.id}|${r.time.millisecondsSinceEpoch}|${r.title}|${r.body}').join(';');
    if (signature == _lastSignature) return;
    _lastSignature = signature;

    await _plugin.cancelAllPendingNotifications();
    final details = NotificationDetails(
      android: AndroidNotificationDetails(
        _channelId,
        channelName,
        importance: Importance.high,
        priority: Priority.high,
        styleInformation: const BigTextStyleInformation(''),
      ),
    );
    final now = DateTime.now();
    for (final r in reminders) {
      if (!r.weekly && r.time.isBefore(now)) continue;
      try {
        await _plugin.zonedSchedule(
          id: r.id,
          scheduledDate: tz.TZDateTime.from(r.time, tz.local),
          notificationDetails: details,
          androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
          title: r.title,
          body: r.body,
          matchDateTimeComponents: r.weekly ? DateTimeComponents.dayOfWeekAndTime : null,
        );
      } on Object catch (error) {
        debugPrint('Could not schedule reminder ${r.id}: $error');
      }
    }
  }

  Future<void> cancelAll() async {
    _lastSignature = '';
    if (_ready) await _plugin.cancelAllPendingNotifications();
  }

  Future<void> showNow({
    required int id,
    required String title,
    required String body,
    required String channelName,
  }) async {
    if (!_ready) return;
    await _plugin.show(
      id: id,
      title: title,
      body: body,
      notificationDetails: NotificationDetails(
        android: AndroidNotificationDetails(
          _channelId,
          channelName,
          importance: Importance.high,
          priority: Priority.high,
        ),
      ),
    );
  }
}
