import 'package:get/get.dart';
import 'package:step_app/logger/app_logger.dart';
import 'package:step_app/networking/common_show_dialogs.dart';
import 'package:step_app/networking/repository/notification_repository.dart';
import 'package:step_app/screens/bottomNavigation/notification/model/notification_list_model.dart';
import 'package:step_app/utilities/constants.dart';

class NotificationListController extends GetxController {

  RxBool isLoading = true.obs;


  RxList<Data> notificationList = <Data>[].obs;
  Future<void> getNotificationList() async {
    await NotificationRepository.getNotificationList().then((value) async {
      if (value.success == true) {
        notificationList.value = value.data ?? [];
      } else {
        await showdialogApiError(value.msg ?? "");
      }
      isLoading.value = false;
    }).onError((error, stackTrace) async {
      AppLogger.logD(error.toString());
      isLoading.value = false;
      await showdialogApiError(Constant.errorMsg);
    });
  }
}
