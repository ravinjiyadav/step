import 'package:get/get.dart';
import 'package:step_app/logger/app_logger.dart';
import 'package:step_app/networking/common_show_dialogs.dart';
import 'package:step_app/networking/repository/notification_repository.dart';
import 'package:step_app/utilities/constants.dart';

class NotificationDetailsController extends GetxController {
  Future<void> updateNotification(String? id) async {
    Map req = {
      "notification_id": id
    }
    ;
    await NotificationRepository.updateNotification(req).then((value) async {
      if (value["success"] == true) {
      } else {
        await showdialogApiError(value["msg"] ?? "");
      }
    }).onError((error, stackTrace) async {
      AppLogger.logD(error.toString());
      await showdialogApiError(Constant.errorMsg);
    });
  }
}
