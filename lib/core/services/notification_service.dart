import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/timezone.dart' as tz;

import '../../app/theme.dart';

/// Something to show at a set time, even when the app is closed.
typedef Notice = ({DateTime at, String title, String body});

/// Notifications that the phone shows by itself. Nothing goes over the
/// internet.
class NotificationService {
  final _plugin = FlutterLocalNotificationsPlugin();

  /// Browsers can't show anything once the page is closed.
  bool get isSupported =>
      !kIsWeb &&
      (defaultTargetPlatform == TargetPlatform.android ||
          defaultTargetPlatform == TargetPlatform.iOS);

  AndroidFlutterLocalNotificationsPlugin? get _android => _plugin
      .resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin
      >();

  IOSFlutterLocalNotificationsPlugin? get _ios => _plugin
      .resolvePlatformSpecificImplementation<
        IOSFlutterLocalNotificationsPlugin
      >();

  late final Future<void> _ready = _plugin.initialize(
    settings: const InitializationSettings(
      android: AndroidInitializationSettings('ic_notification'),
      // Asks later, when the learner turns a reminder on.
      iOS: DarwinInitializationSettings(
        requestAlertPermission: false,
        requestBadgePermission: false,
        requestSoundPermission: false,
      ),
    ),
  );

  /// Asks the learner, or says what they answered before.
  Future<bool> ask() => _allowed(
    () async =>
        await _android?.requestNotificationsPermission() ??
        await _ios?.requestPermissions(alert: true, sound: true),
  );

  /// Whether they may be shown, without asking.
  Future<bool> isAllowed() => _allowed(
    () async =>
        await _android?.areNotificationsEnabled() ??
        (await _ios?.checkPermissions())?.isEnabled,
  );

  Future<bool> _allowed(Future<bool?> Function() check) async {
    if (!isSupported) return false;
    try {
      await _ready;
      return await check() ?? false;
    } catch (e) {
      debugPrint('Could not check notifications: $e');
      return false;
    }
  }

  Future<void> _last = Future.value();

  /// Forgets everything planned before and plans [notices] instead. One call
  /// at a time, so two can't mix.
  Future<void> replaceAll(List<Notice> notices) =>
      _last = _last.then((_) => _replaceAll(notices));

  Future<void> _replaceAll(List<Notice> notices) async {
    if (!isSupported) return;
    try {
      await _ready;
      await _plugin.cancelAllPendingNotifications();
      for (final (id, notice) in notices.indexed) {
        await _plugin.zonedSchedule(
          id: id,
          title: notice.title,
          body: notice.body,
          // The same moment, whatever the time zone is called.
          scheduledDate: tz.TZDateTime.from(notice.at, tz.UTC),
          notificationDetails: _details,
          // A few minutes late is fine, and needs no extra permission.
          androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
        );
      }
    } catch (e) {
      debugPrint('Could not plan the reminders: $e');
    }
  }

  static const _details = NotificationDetails(
    android: AndroidNotificationDetails(
      'reminders',
      'Reminders',
      channelDescription: 'A nudge to study, when you asked for one',
      color: AppColors.primary,
    ),
    iOS: DarwinNotificationDetails(),
  );
}
