import 'dart:async';
import 'dart:io' show Platform;

import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:timezone/data/latest.dart' as tz;
import 'package:timezone/timezone.dart' as tz;

class NotificationService {
  // Singleton: mọi nơi gọi NotificationService() đều dùng chung 1 đối tượng
  static final NotificationService _instance = NotificationService._internal();
  factory NotificationService() => _instance;
  NotificationService._internal();

  final FlutterLocalNotificationsPlugin _plugin =
      FlutterLocalNotificationsPlugin();

  // Windows chưa dùng được zonedSchedule -> dùng Timer (chạy khi app đang mở)
  final Map<int, Timer> _timers = {};

  Future<void> init() async {
    if (kIsWeb) return;

    tz.initializeTimeZones();
    tz.setLocalLocation(tz.getLocation('Asia/Ho_Chi_Minh'));

    const android = AndroidInitializationSettings('@mipmap/ic_launcher');
    const darwin = DarwinInitializationSettings();
    const windows = WindowsInitializationSettings(
      appName: 'Buoi5 Todo',
      appUserModelId: 'com.example.buoi5',
      guid: 'd49b0314-ee7a-4626-bf79-97cdb8a991bb',
    );

    await _plugin.initialize(
      settings: const InitializationSettings(
        android: android,
        iOS: darwin,
        macOS: darwin,
        windows: windows,
      ),
    );

    await _requestPermission();
  }

  Future<void> _requestPermission() async {
    if (kIsWeb || !(Platform.isAndroid || Platform.isIOS)) return;
    var status = await Permission.notification.status;
    if (status.isDenied) {
      status = await Permission.notification.request();
    }
    if (status.isPermanentlyDenied) {
      await openAppSettings();
    }
  }

  // Chi tiết notification cho mọi nền tảng
  NotificationDetails _details() {
    return NotificationDetails(
      android: const AndroidNotificationDetails(
        'todo_channel',
        'Nhắc việc',
        channelDescription: 'Thông báo nhắc công việc',
        importance: Importance.max,
        priority: Priority.high,
        playSound: true,
        enableVibration: true,
      ),
      iOS: const DarwinNotificationDetails(),
      windows: const WindowsNotificationDetails(
        duration: WindowsNotificationDuration.long, // ~25 giây thay vì ~5 giây
        scenario: WindowsNotificationScenario.reminder,
      ),
    );
  }

  // (1) Thông báo NGAY: đã thêm lịch cho công việc
  Future<void> showAddedNotification(String title, DateTime time) async {
    if (kIsWeb) return;
    final h = time.hour.toString().padLeft(2, '0');
    final m = time.minute.toString().padLeft(2, '0');
    await _plugin.show(
      id: DateTime.now().millisecondsSinceEpoch.remainder(100000000),
      title: 'Đã thêm lịch cho công việc',
      body: '"$title" lúc $h:$m ${time.day}/${time.month}/${time.year}',
      notificationDetails: _details(),
    );
  }

  // Nhắc LẶP LẠI MỖI NGÀY vào giờ:phút đã chọn
  Future<void> scheduleDaily({
    required int id,
    required String title,
    required int hour,
    required int minute,
  }) async {
    if (kIsWeb) return;

    if (Platform.isWindows) {
      // Windows: dùng Timer, chỉ chạy khi app đang mở
      final now = DateTime.now();
      var next = DateTime(now.year, now.month, now.day, hour, minute);
      if (next.isBefore(now)) next = next.add(const Duration(days: 1));
      _timers[id]?.cancel();
      _timers[id] = Timer(next.difference(now), () {
        _plugin.show(
          id: id,
          title: 'Đến giờ làm nhiệm vụ',
          body: title,
          notificationDetails: _details(),
        );
        scheduleDaily(id: id, title: title, hour: hour, minute: minute);
      });
      return;
    }

    final now = tz.TZDateTime.now(tz.local);
    var next = tz.TZDateTime(
      tz.local,
      now.year,
      now.month,
      now.day,
      hour,
      minute,
    );
    if (next.isBefore(now)) next = next.add(const Duration(days: 1));

    await _plugin.zonedSchedule(
      id: id,
      title: 'Đến giờ làm nhiệm vụ',
      body: title,
      scheduledDate: next,
      notificationDetails: _details(),
      androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
      matchDateTimeComponents: DateTimeComponents.time, // lặp mỗi ngày
    );
  }

  // Hủy lịch nhắc
  Future<void> cancelReminder(int id) async {
    _timers[id]?.cancel();
    _timers.remove(id);
    if (kIsWeb) return;
    await _plugin.cancel(id: id);
  }

  // (2) Đặt lịch nhắc theo thời gian đã chọn
  Future<void> scheduleTodoReminder({
    required int id,
    required String title,
    required DateTime time,
  }) async {
    if (kIsWeb) return;

    if (Platform.isWindows) {
      final delay = time.difference(DateTime.now());
      if (delay.isNegative) return;
      _timers[id]?.cancel();
      _timers[id] = Timer(delay, () {
        _plugin.show(
          id: id,
          title: 'Đến giờ làm việc',
          body: title,
          notificationDetails: _details(),
        );
        _timers.remove(id);
      });
      return;
    }

    await _plugin.zonedSchedule(
      id: id,
      title: 'Đến giờ làm việc',
      body: title,
      scheduledDate: tz.TZDateTime.from(time, tz.local),
      notificationDetails: _details(),
      androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
    );
  }
}
