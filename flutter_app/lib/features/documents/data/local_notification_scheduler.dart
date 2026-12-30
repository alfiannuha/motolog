import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/data/latest_all.dart' as tz_data;
import 'package:timezone/timezone.dart' as tz;

import '../domain/notification_scheduler.dart';

/// Local notification scheduler backed by flutter_local_notifications.
/// All failures are swallowed so offline-first document mutations never fail
/// just because notifications are unavailable or denied.
class LocalDocumentNotificationScheduler
    implements DocumentNotificationScheduler {
  LocalDocumentNotificationScheduler([
    FlutterLocalNotificationsPlugin? plugin,
    this.onDocumentTap,
  ]) : _plugin = plugin ?? FlutterLocalNotificationsPlugin();

  final FlutterLocalNotificationsPlugin _plugin;
  void Function(String documentId)? onDocumentTap;
  Future<bool>? _ready;

  Future<bool> _ensureInitialized() => _ready ??= _initialize();

  Future<bool> _initialize() async {
    try {
      tz_data.initializeTimeZones();
      // shortcut: picks the first zone matching the device's current offset
      // when the OS zone name is not IANA, so DST transitions may differ;
      // upgrade with a platform timezone package if exact DST matters.
      final now = DateTime.now();
      try {
        tz.setLocalLocation(tz.getLocation(now.timeZoneName));
      } catch (_) {
        for (final location in tz.timeZoneDatabase.locations.values) {
          if (tz.TZDateTime.now(location).timeZoneOffset ==
              now.timeZoneOffset) {
            tz.setLocalLocation(location);
            break;
          }
        }
      }
      const settings = InitializationSettings(
        android: AndroidInitializationSettings('@mipmap/ic_launcher'),
        iOS: DarwinInitializationSettings(),
      );
      final ok = await _plugin.initialize(
        settings: settings,
        onDidReceiveNotificationResponse: (response) {
          final payload = response.payload;
          if (payload != null && payload.isNotEmpty) {
            onDocumentTap?.call(payload);
          }
        },
      );
      try {
        await _plugin
            .resolvePlatformSpecificImplementation<
              AndroidFlutterLocalNotificationsPlugin
            >()
            ?.requestNotificationsPermission();
      } catch (_) {
        // Older Android versions don't need the runtime permission.
      }
      return ok ?? true;
    } catch (_) {
      return false;
    }
  }

  @override
  Future<void> schedule({
    required int id,
    required DateTime when,
    required String title,
    required String body,
    required String payload,
  }) async {
    final ready = await _ensureInitialized();
    if (!ready) return;
    final scheduled = tz.TZDateTime(
      tz.local,
      when.year,
      when.month,
      when.day,
      when.hour,
      when.minute,
    );
    await _plugin.zonedSchedule(
      id: id,
      title: title,
      body: body,
      scheduledDate: scheduled,
      payload: payload,
      androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
      notificationDetails: const NotificationDetails(
        android: AndroidNotificationDetails(
          'motolog_documents',
          'Pengingat dokumen',
          channelDescription: 'Pengingat masa berlaku dokumen kendaraan',
          importance: Importance.high,
          priority: Priority.high,
        ),
        iOS: DarwinNotificationDetails(),
      ),
    );
  }

  @override
  Future<void> cancelMany(Iterable<int> ids) async {
    final ready = await _ensureInitialized();
    if (!ready) return;
    for (final id in ids) {
      await _plugin.cancel(id: id);
    }
  }
}
