import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:step_app/firebase/flutter_local_notification.dart';
import 'package:step_app/firebase_options.dart';
import 'package:step_app/logger/app_logger.dart';
import '../routes/route_name.dart';

class FireBaseMessage {
  static String? initialRouteFromFCM;

  // static RemoteMessage? message;

  static RemoteMessage? initialMessage;

  static Future<void> initFirebase() async {
    initialMessage = await FirebaseMessaging.instance.getInitialMessage();

    // message = initialMessage;

    // If the message is not null, it means the app was opened from a terminated state
    // by tapping on a notification.

    AppLogger.logD('InitialMessage ');
    AppLogger.logD('InitialMessage $initialMessage');
    AppLogger.logD('InitialMessage ${initialMessage?.data}');

    if (initialMessage?.data["screen"] != null) {
      AppLogger.logD('Set route ');
      //  initialRouteFromFCM = RouteName.notificationListScreen;
      initialRouteFromFCM = initialMessage?.data["screen"];
    }

    // NotificationSettings settings =
    // await FirebaseMessaging.instance.requestPermission(
    //   alert: true,
    //   badge: true,
    //   provisional: false,
    //   sound: true,
    // );

    FirebaseMessaging.onMessage.listen((message) async {
      AppLogger.logD('onMessage in App ${message.data}');
      if (message.notification != null) {
        LocalNotificationService.display(message);
      }
    });

    FirebaseMessaging.onMessageOpenedApp.listen((message) async {
      AppLogger.logD('onMessageOpenedApp');
      AppLogger.logD(message.data);

      handleNavigationFromNotification(message);
    });

    FirebaseMessaging.onBackgroundMessage(backgroundHandler);
  }

  static void handleNavigationFromNotification(RemoteMessage? message) {
    final data = message?.data;
    AppLogger.logD("Handling navigation for data: $data");

    final screen = data?['screen'];
    final id = data?['data_id'];
    if (screen != null) {
      if (screen == 'ReminderScreen' && id != null) {

        // Get.offAllNamed(
        //   RouteName.notificationListScreen,
        //   arguments: {'id': id},
        // );

        Get.offAllNamed(
          RouteName.reminderInnerScreen,
          arguments: {"id": id},
        );


      } else {
        //Set when get invalid screen name
        Get.offAllNamed(RouteName.initialSplashScreen);
      }
    }
  }
}

@pragma('vm:entry-point')
Future<void> backgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  LocalNotificationService.initialize();
  AppLogger.logD("background call");
}