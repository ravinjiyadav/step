// ignore_for_file: prefer_const_constructors, avoid_print
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

class LocalNotificationService {
  static final FlutterLocalNotificationsPlugin _notificationsPlugin =
      FlutterLocalNotificationsPlugin();

  static void initialize() {
    final InitializationSettings initializationSettings =
        InitializationSettings(
            android: AndroidInitializationSettings(
              "@mipmap/ic_launcher",
            ),
            iOS: DarwinInitializationSettings(
              requestSoundPermission: true,
              requestBadgePermission: true,
              requestAlertPermission: true,
            ));
    _notificationsPlugin.initialize(
      initializationSettings,
      onDidReceiveNotificationResponse: (route) async {},
    );
  }

  static void display(RemoteMessage message) async {
    try {
      bool isShow = true;
      if (isShow) {
        isShow = false;

        final id = DateTime.now().millisecondsSinceEpoch ~/ 1000;

        final NotificationDetails notificationDetails = NotificationDetails(
          android: AndroidNotificationDetails(
              'propertynuchannelId', 'propertynu_notification_channel',
              importance: Importance.high,
              priority: Priority.high,
              playSound: true),
        );

        await _notificationsPlugin.show(id, message.notification!.title,
            message.notification!.body, notificationDetails,
            payload: message.data['route']);

        await Future.delayed(Duration(seconds: 10));
        isShow = true;
      }
    } on Exception catch (e) {
      print(e);
    }
  }
}

//
// RemoteMessage dummyMessage = RemoteMessage(
//   notification: RemoteNotification(
//     title: "Demo Notification",
//     body: "This is a test notification",
//   ),
//   data: {"route": "/dummyRoute"},
// );
//
// // Call the display method
// AppLogger.logD(dummyMessage);
// LocalNotificationService.display(dummyMessage);