import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:step_app/firebase/flutter_local_notification.dart';
import 'package:step_app/logger/app_logger.dart';

class FireBaseMessage{

  static Future<void> initFirebase() async {
    FirebaseMessaging.instance.getInitialMessage().then(
          (message) async {
        AppLogger.logD('InitialMessage ');
      },
    );

    // NotificationSettings settings =
    // await FirebaseMessaging.instance.requestPermission(
    //   alert: true,
    //   badge: true,
    //   provisional: false,
    //   sound: true,
    // );

    FirebaseMessaging.onMessage.listen(
          (message) async {
            AppLogger.logD('onMessage in App');
            AppLogger.logD('onMessage in App ${message}');
            AppLogger.logD('onMessage in App ${message.data}');
        if (message.notification != null) {
          LocalNotificationService.display(message);
        }
      },
    );

    FirebaseMessaging.onMessageOpenedApp.listen(
          (message) async {
            AppLogger.logD('onMessageOpenedApp');
            AppLogger.logD(message.data);
      },
    );

    FirebaseMessaging.onBackgroundMessage(backgroundHandler);

  }
}

@pragma('vm:entry-point')
Future<void> backgroundHandler(RemoteMessage message) async {

  AppLogger.logD("background call");
  if (message.notification != null) {
    LocalNotificationService.display(message);
  }
}