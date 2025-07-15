import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:step_app/logger/app_logger.dart';
import 'package:step_app/networking/api_service.dart';
import 'package:step_app/networking/common_show_dialogs.dart';
import 'package:step_app/routes/app_routes.dart';
import 'package:step_app/screens/drawer_menu/edit_profile/country_state_city/country_state_city_controller.dart';
import 'package:step_app/utilities/app_notifier.dart';

class ProfileInfoWithCountryController extends GetxController {
  RxBool isLoading = false.obs;
  // RxInt stepBarCount
  final countryController = Get.put(CountryStateCityController());

  final GlobalKey<FormState> formKey = GlobalKey();

  updateCountryStateCity() async {
    isLoading.value = true;

    final Map<String, dynamic> rawData = {
      "city_id": countryController.selectCityId.value,
    };

    AppLogger.logD('raw data--->$rawData');

    final Map res = await ApiService.updateCityAPi(rawData);

    if (res["success"]) {
      AppNotifier.showSuccessSnackBar(message: res["msg"]);
      Routes.bottomBarScreen();
    } else {
      showdialogApiError(res["msg"]);
    }
    isLoading.value = false;
  }
}
