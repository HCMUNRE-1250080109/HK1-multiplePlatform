import 'package:flutter/material.dart';
import 'package:buoi5/services/notification_services.dart';
import 'package:overlay_support/overlay_support.dart';

extension NotificationServiceScheduling on NotificationService {
  void scheduleNotificationAfter(
    Duration delay,
    String channelId,
    String title,
    String body,
  ) {
    Future<void>.delayed(delay, () {
      showSimpleNotification(Text(title), subtitle: Text(body));
    });
  }
}

class ScreenNotiEx extends StatelessWidget {
  const ScreenNotiEx({super.key});
  @override
  Widget build(BuildContext context) {
    NotificationService notificationService = NotificationService();
    notificationService.init();
    return Scaffold(
      appBar: AppBar(title: Text("Screen Noti Example")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Huỳnh Đại Lục 1250080109'),
            Image.asset(
              'assets/images/sinhvien.jpg',
              width: 100,
              height: 100,
              fit: BoxFit.cover,
            ),
            SizedBox(height: 20),
            //nut
            ElevatedButton(
              onPressed: () {
                showSimpleNotification(
                  const Text('Nhắc học ngoại ngữ'),
                  subtitle: const Text('Đã đến giờ học ngoại ngữ'),
                );
              },
              child: Text("Gửi thông báo nhắc học ngoại ngữ"),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                notificationService.scheduleNotificationAfter(
                  Duration(minutes: 2),
                  'drink_water_channel',
                  'Uống nước',
                  'Nhắn uống nước đúng giờ',
                );
              },
              child: Text("Gửi thông báo nhắc uống nước sau 2 phút"),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                notificationService.scheduleNotificationAfter(
                  Duration(minutes: 10),
                  'learn_english_channel',
                  'Học anh văn',
                  'Nhắc học sau 10p',
                );
              }, //tb sau 10p
              child: Text("Hẹn giờ gửi tb học ngoại ngữ sau 10 phút"),
            ),
          ],
        ),
      ),
    );
  }
}
