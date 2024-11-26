import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:step_app/firebase/flutter_local_notification.dart';
import 'package:step_app/logger/app_logger.dart';

class FireBaseMessage{



  static void initFirebase(){
    FirebaseMessaging.instance.getInitialMessage().then(
          (message) async {
        AppLogger.logD('InitialMessage ');
      },
    );

    FirebaseMessaging.onMessage.listen(
          (message) async {
            AppLogger.logD('onMessage in App');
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


  }
}