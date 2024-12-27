import 'package:get/get.dart';
import 'package:step_app/logger/app_logger.dart';
import 'package:step_app/networking/common_show_dialogs.dart';
import 'package:step_app/networking/repository/notification_repository.dart';
import 'package:step_app/screens/bottomNavigation/notification/model/notification_list_model.dart';
import 'package:step_app/utilities/constants.dart';

class NotificationListController extends GetxController {
  // RxBool isLoading = true.obs;
  //
  //
  // RxList<Data> notificationList = <Data>[].obs;
  // Future<void> getNotificationList() async {
  //   await NotificationRepository.getNotificationList().then((value) async {
  //     if (value.success == true) {
  //       notificationList.value = value.data ?? [];
  //     } else {
  //       await showdialogApiError(value.msg ?? "");
  //     }
  //     isLoading.value = false;
  //   }).onError((error, stackTrace) async {
  //     AppLogger.logD(error.toString());
  //     isLoading.value = false;
  //     await showdialogApiError(Constant.errorMsg);
  //   });
  // }

  RxList<Data> notificationList = <Data>[].obs;

  RxBool isLoading = false.obs;
  RxBool hasMore = true.obs;
  RxInt page = 1.obs;
  final int limit = 10;

  Future<void> getNotificationList() async {
    if (isLoading.value || !hasMore.value) return;

    AppLogger.logD("Fetch Next 2");
    isLoading.value = true;

    final Map<String, dynamic> rawData = {
      "page": page.value,
      "limit": limit,
    };

    try {
      await NotificationRepository.getNotificationList(rawData)
          .then((value) async {
        if (value.success == true) {
          List<Data> notificationList2 = value.data ?? [];
          if (notificationList2.isEmpty) {
            hasMore.value = false; // No more posts to load
          } else {
            if (notificationList2.length < 10) {
              hasMore.value = false; // No more posts to load
            }
            notificationList
                .addAll(notificationList2); // Add fetched posts to the list
            page.value++; // Increment the page for next fetch
          }
        } else {
          await showdialogApiError(value.msg ?? "");
        }
        isLoading.value = false;
      });

      //     .onError((error, stackTrace) async {
      //   AppLogger.logD(error.toString());
      //   isLoading.value = false;
      //   await showdialogApiError(Constant.errorMsg);
      // }
    //  );
    } catch (e) {
      AppLogger.logD("Error: $e");
    } finally {
      isLoading.value = false;
    }
  }

  void resetData() {
    isLoading.value = false; // Observable boolean
    hasMore.value = true; // Observable boolean
    page = 1.obs; // Observable page counter

    notificationList.value = [];
  }
}
