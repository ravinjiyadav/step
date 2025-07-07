// ignore_for_file: prefer_const_constructors, avoid_print, prefer_typing_uninitialized_variables
import 'dart:convert';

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
          "Clicked on local notification onDidReceiveNotificationResponse $response",
        );

        AppLogger.logD('--- NotificationResponse Details ---');
        AppLogger.logD('Payload: ${response.payload}');

        // if (response.payload != null) {
        //   if (response.payload == 'ReminderScreen') {
        //     Get.offAllNamed(RouteName.notificationListScreen);
        //   }
        // }
        // },

        try {
          if (response.payload != null && response.payload!.isNotEmpty) {
            final payloadMap =
            jsonDecode(response.payload!) as Map<String, dynamic>;

            final screen = payloadMap['screen'];
            final id = payloadMap['data_id'];

            if (screen != null && screen == 'ReminderScreen' && id != null) {
              // Navigate to ReminderScreen and pass the ID

              Get.offAllNamed(
                RouteName.reminderInnerScreen,
                arguments: {"id": id},
              );

              // Get.offAllNamed(
              //   RouteName.notificationListScreen,
              //   arguments: {'id': id},
              // );
            }
          }
        } catch (e) {
          AppLogger.logD('Payload parsing error: $e');
          Get.offAllNamed(RouteName.initialSplashScreen);
        }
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

        //  final id = DateTime.now().millisecondsSinceEpoch ~/ 1000;
        final id;
        if (remote.data["data_id"] != null) {
          id =
              int.tryParse(remote.data["data_id"]) ??
                  DateTime.now().microsecondsSinceEpoch;
        } else {
          id = DateTime.now().millisecondsSinceEpoch ~/ 1000;
        }

        AppLogger.logD("Id is ${remote.data["data_id"]}");

        String? imageUrl =
            remote.notification?.android?.imageUrl ??
                remote.notification?.apple?.imageUrl;

        NotificationDetails notificationDetails;

        if (imageUrl != null &&
            imageUrl.isNotEmpty &&
            imageUrl.startsWith('http')) {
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
              //  sound: RawResourceAndroidNotificationSound('sound_tune'),
            ),
            iOS: DarwinNotificationDetails(
              presentSound: true,
              presentAlert: true,
              presentBadge: true,
              // Add attachments for iOS local notifications if image downloaded
              attachments: largeIconPath.isNotEmpty
                  ? [DarwinNotificationAttachment(largeIconPath)]
                  : null, // Pro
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
              //  sound: RawResourceAndroidNotificationSound('sound_tune'),
            ),
            iOS: DarwinNotificationDetails(
              presentSound: true,
              presentAlert: true,
              presentBadge: true,
            ),
          );
        }

        await _notificationsPlugin.show(
          //  id,
          id,
          remote.notification!.title,
          remote.notification!.body,
          notificationDetails,
          payload: jsonEncode(remote.data),
        );

        await Future.delayed(Duration(seconds: 10));
        isShow = true;
      }
    } on Exception catch (e) {
      print(e);
    }
  }

  // static Future<String> _downloadAndSaveFile(
  //   String url,
  //   String fileName,
  // ) async {
  //   try {
  //     final Directory directory = await getApplicationDocumentsDirectory();
  //     final String filePath = '${directory.path}/$fileName';
  //     final response = await http.get(Uri.parse(url));
  //     final file = File(filePath);
  //     await file.writeAsBytes(response.bodyBytes);
  //     return filePath;
  //   } catch (e) {
  //     return "";
  //   }
  // }

  static Future<String> _downloadAndSaveFile(
      String url,
      String fileNamePrefix,
      ) async {
    try {
      final directory = await getApplicationDocumentsDirectory();

      // Extract file extension from the URL
      final extension = url.split('.').last.split('?').first;
      final fileName = '$fileNamePrefix.${extension.toLowerCase()}';

      final filePath = '${directory.path}/$fileName';
      final response = await http.get(Uri.parse(url));
      final file = File(filePath);
      await file.writeAsBytes(response.bodyBytes);
      return filePath;
    } catch (e) {
      print("File download error: $e");
      return "";
    }
  }
}





