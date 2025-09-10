import 'package:get/get.dart';
import 'package:step_app/logger/app_logger.dart';
import 'package:step_app/networking/api_service.dart';
import 'package:step_app/routes/app_routes.dart';
import 'package:step_app/screens/bottomNavigation/dashboard/model/dashboard_profile_percent.dart';

class DashboardController extends GetxController {
  ////////////Get  APi Profile Percent

  Rx<DashboardProfilePercentModel> percentModel =
      DashboardProfilePercentModel().obs;

  Future<void> getProfilePercent() async {
    final Map res = await ApiService.profilePercentAPi();

    if (res["success"] == true) {
      AppLogger.logD("HealthData from   ${res["data"]}");

      final parsedModel = DashboardProfilePercentModel.fromJson(res["data"]);
      percentModel.value = parsedModel;

      AppLogger.logD(
        "percent: ${percentModel.value.healthProfilePercentage}, " +
            "as double: ${(percentModel.value.healthProfilePercentage ?? 0) / 100} ",
      );

      if (percentModel.value.isShow == true ||
          percentModel.value.isCityId == null) {
        Routes.stayHealthyHealthProfileScreen();
      }

      update();
    } else {
      AppLogger.logD("API failed: $res");
    }
  }
}
