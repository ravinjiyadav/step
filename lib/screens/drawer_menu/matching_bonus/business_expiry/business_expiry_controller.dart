import 'package:get/get.dart';
import 'package:step_app/logger/app_logger.dart';
import 'package:step_app/networking/network_calls.dart';

import 'business_model.dart';

class BusinessExpiryController extends GetxController {
  RxList<BusinessData> businessList = <BusinessData>[].obs;

  RxBool isLoading = false.obs;

  Future<void> fetchBusinessList(
      {required num nodeId, required num balance}) async {
    isLoading.value = true;

    businessList.clear();
    final Map<String, dynamic> rawData = {
      "node_id": nodeId,
      "remaining_balance": balance
    };

    try {
      await NetworkCalls.getBusinessList(rawData).then((value) async {
        if (value.success == true) {
          List<BusinessData> notificationList2 = value.data ?? [];

          businessList.addAll(notificationList2);
        } else {
          AppLogger.logD(value.msg ?? "");
        }
        isLoading.value = false;
      }).onError((error, stackTrace) async {
        AppLogger.logD(error.toString());
        isLoading.value = false;
      });
    } catch (e) {
      AppLogger.logD("Error: $e");
    } finally {
      isLoading.value = false;
    }
  }
}
