import 'package:get/get.dart';
import 'package:step_app/logger/app_logger.dart';
import 'package:step_app/models/alert_message_model.dart';
import 'package:step_app/networking/api_service.dart';

class WarningMessageController extends GetxController {
  RxBool isMsgLoading = false.obs;

  @override
  void onInit() {
    // getAlertMessageApi();
    super.onInit();
  }

  Rx<AlertMessageModel> alertMessageModel = AlertMessageModel().obs;

  Future<void> getAlertMessageApi() async {
    isMsgLoading.value = true;

    final Map res = await ApiService.alertMessage();

    AlertMessageModel alertMessageModel = AlertMessageModel();

    if (res["success"]) {
      alertMessageModel = AlertMessageModel.fromJson(res);
      AppLogger.logD("alertMessageModel $alertMessageModel");
    }
    this.alertMessageModel.value = alertMessageModel;
    isMsgLoading.value = false;
  }
}
