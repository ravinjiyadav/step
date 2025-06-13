// ignore_for_file: prefer_const_constructors, avoid_print
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:get/get.dart';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:path_provider/path_provider.dart';
import 'package:step_app/logger/app_logger.dart';
import 'package:step_app/routes/route_name.dart';

class LocalNotificationService {
  static final FlutterLocalNotificationsPlugin _notificationsPlugin =
      FlutterLocalNotificationsPlugin();

  static void initialize() {
    final InitializationSettings initializationSettings =
        InitializationSettings(
          android: AndroidInitializationSettings("@mipmap/ic_launcher"),
          iOS: DarwinInitializationSettings(
            requestSoundPermission: true,
            requestBadgePermission: true,
            requestAlertPermission: true,
          ),
        );
    _notificationsPlugin.initialize(
      initializationSettings,
      onDidReceiveNotificationResponse: (NotificationResponse response) async {
        AppLogger.logD(
          "Clicked on local notification onDidReceiveNotificationResponse",
        );

        Get.offAllNamed(RouteName.notificationListScreen);
      },
      onDidReceiveBackgroundNotificationResponse: notificationTapBackground,
    );
  }

  @pragma('vm:entry-point')
  static void notificationTapBackground(
    NotificationResponse notificationResponse,
  ) {}

  static void display(RemoteMessage remote) async {
    try {
      bool isShow = true;
      if (isShow) {
        isShow = false;

        final id = DateTime.now().millisecondsSinceEpoch ~/ 1000;

        String? imageUrl =
            remote.notification?.android?.imageUrl ??
            remote.notification?.apple?.imageUrl;

        NotificationDetails notificationDetails;

        if (imageUrl != null && imageUrl.isNotEmpty && imageUrl.startsWith('http')) {
          final largeIconPath = await _downloadAndSaveFile(
            imageUrl,
            'largeIcon',
          );

          final BigPictureStyleInformation bigPictureStyleInformation =
              BigPictureStyleInformation(
                FilePathAndroidBitmap(largeIconPath),
                contentTitle: remote.notification?.title,
                summaryText: remote.notification?.body,
              );

          notificationDetails = NotificationDetails(
            android: AndroidNotificationDetails(
              'stepmintchannelId',
              'stepmint_notification_channel',
              styleInformation: bigPictureStyleInformation,
              importance: Importance.high,
              priority: Priority.high,
              playSound: true,
              sound: RawResourceAndroidNotificationSound('sound_tune'),
            ),
          );
        } else {
          // Normal notification without image
          notificationDetails = NotificationDetails(
            android: AndroidNotificationDetails(
              'stepmintchannelId',
              'stepmint_notification_channel',
              importance: Importance.high,
              priority: Priority.high,
              playSound: true,
              sound: RawResourceAndroidNotificationSound('sound_tune'),
            ),
          );
        }

        // String? imageUrl =
        //     remote.notification?.android?.imageUrl ??
        //     remote.notification?.apple?.imageUrl;
        //
        // // Download image to file
        // final largeIconPath = await _downloadAndSaveFile(
        //   imageUrl!,
        //   'largeIcon',
        // );
        //
        // final BigPictureStyleInformation bigPictureStyleInformation =
        //     BigPictureStyleInformation(
        //       FilePathAndroidBitmap(largeIconPath),
        //       contentTitle: remote.notification?.title,
        //       summaryText: remote.notification?.body,
        //     );
        //
        // final NotificationDetails notificationDetails = NotificationDetails(
        //   android: AndroidNotificationDetails(
        //     'stepmintchannelId',
        //     'stepmint_notification_channel',
        //     styleInformation: bigPictureStyleInformation,
        //     importance: Importance.high,
        //     priority: Priority.high,
        //     playSound: true,
        //     sound: RawResourceAndroidNotificationSound('sound_tune')
        //   ),
        // );

        await _notificationsPlugin.show(
          id,
          remote.notification!.title,
          remote.notification!.body,
          notificationDetails,
          payload: remote.data['route'],
        );

        await Future.delayed(Duration(seconds: 10));
        isShow = true;
      }
    } on Exception catch (e) {
      print(e);
    }
  }

  static Future<String> _downloadAndSaveFile(
    String url,
    String fileName,
  ) async {
    try {
      final Directory directory = await getApplicationDocumentsDirectory();
      final String filePath = '${directory.path}/$fileName';
      final response = await http.get(Uri.parse(url));
      final file = File(filePath);
      await file.writeAsBytes(response.bodyBytes);
      return filePath;
    } catch (e) {
      return "";
    }
  }
}
