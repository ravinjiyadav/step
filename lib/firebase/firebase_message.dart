import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:step_app/firebase/flutter_local_notification.dart';
import 'package:step_app/firebase_options.dart';
import 'package:step_app/logger/app_logger.dart';

import '../background_services/navigation_service.dart';
import '../routes/route_name.dart';

class FireBaseMessage {
  static String? initialRouteFromFCM;

  static Future<void> initFirebase() async {

    RemoteMessage? initialMessage = await FirebaseMessaging.instance.getInitialMessage();

    // If the message is not null, it means the app was opened from a terminated state
    // by tapping on a notification.

    AppLogger.logD('InitialMessage ');
    if (initialMessage != null) {
      AppLogger.logD('Set route ');
      initialRouteFromFCM = RouteName.notificationListScreen;
    }

    // await FirebaseMessaging.instance.getInitialMessage().then((message) async {
    //   AppLogger.logD('InitialMessage ');
    //
    //   if (message != null) {
    //     AppLogger.logD('Set route ');
    //     initialRouteFromFCM = RouteName.notificationListScreen;
    //   }
    // });

    // NotificationSettings settings =
    // await FirebaseMessaging.instance.requestPermission(
    //   alert: true,
    //   badge: true,
    //   provisional: false,
    //   sound: true,
    // );

    FirebaseMessaging.onMessage.listen((message) async {
      AppLogger.logD('onMessage in App');
      AppLogger.logD('onMessage in App ${message}');
      AppLogger.logD('onMessage in App ${message.data}');
      if (message.notification != null) {
        LocalNotificationService.display(message);
      }
    });

    FirebaseMessaging.onMessageOpenedApp.listen((message) async {
      AppLogger.logD('onMessageOpenedApp');
      AppLogger.logD(message.data);

      if (message.notification != null) {
        Get.offAllNamed(RouteName.notificationListScreen);
      }
    });

    FirebaseMessaging.onBackgroundMessage(backgroundHandler);
  }
}

@pragma('vm:entry-point')
Future<void> backgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  LocalNotificationService.initialize();
  AppLogger.logD("background call");
}
