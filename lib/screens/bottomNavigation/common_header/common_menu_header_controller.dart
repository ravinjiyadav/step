import 'dart:async';
import 'package:get/get.dart';
import 'package:step_app/logger/app_logger.dart';
import 'package:step_app/networking/repository/notification_repository.dart';

class CommonMenuHeaderController extends GetxController {


  RxInt notificationCount = 0.obs;

  Future<void> getNotificationCount() async {
    await NotificationRepository.getNotificationCount().then((value) async {
      if (value.success == true) {
        notificationCount.value = value.data?.count ?? 0;
      } else {
        AppLogger.logD(value.msg ?? "");
      }
    }).onError((error, stackTrace) async {
      AppLogger.logD(error.toString());
    });
  }
}
