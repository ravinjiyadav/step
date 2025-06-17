import 'package:get/get.dart';
import 'package:step_app/logger/app_logger.dart';
import 'package:step_app/networking/api_service.dart';
import 'package:step_app/screens/set_reminder_module/models/reminder_model.dart';

class ReminderInnerController extends GetxController {
  int id = 0;
  RxBool isLoading = false.obs;
  Rx<ReminderScreenModel> reminderScreenList = ReminderScreenModel().obs;

  Future<void> getReminderScreenApi(id) async {
    isLoading.value = true;
    try {
      final Map<String, dynamic> res = await ApiService.getReminderScreenApi(
        id,
      );
      if (res["success"]) {
        reminderScreenList.value = ReminderScreenModel.fromJson(res);
        update();
      } else {
        AppLogger.logD("API call failed: ${res['error']}");
        update();
      }
    } catch (e) {
      AppLogger.logD("Error: $e");
    } finally {
      isLoading.value = false;
    }
  }

  // Future<void> getReminderScreenApi(int id) async {
  //   try {
  //     isLoading.value = true;

  //     final Map<String, dynamic> res = await ApiService.getReminderScreenApi(
  //       id,
  //     );

  // //     ReminderScreenModel reminderScreenModel = ReminderScreenModel.fromJson(
  // //       res,
  // //     );

  // //     if (reminderScreenModel.success == true) {
  // //       final List<ReminderScreenList> fetchedList =
  // //           reminderScreenModel.reminderScreen ?? [];

  // //       reminderScreenList.addAll(fetchedList);
  // //     } else {
  // //       AppLogger.logD(
  // //         "Failed to fetch reminder list: ${reminderScreenModel.msg}",
  // //       );
  // //     }
  //   } catch (e, stackTrace) {
  //     AppLogger.logD("Error fetching reminder list: $e");
  //     AppLogger.logD("StackTrace: $stackTrace");
  //   } finally {
  //     isLoading.value = false;
  //   }
  // }
}
