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


}
