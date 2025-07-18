import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:step_app/logger/app_logger.dart';
import 'package:step_app/models/country_state_city_model.dart';
import 'package:step_app/networking/api_service.dart';
import 'package:step_app/networking/common_show_dialogs.dart';
import 'package:step_app/routes/app_routes.dart';
import 'package:step_app/utilities/app_notifier.dart';

class ProfileInfoWithCountryController extends GetxController {
  RxBool isLoading = false.obs;
  // // RxInt stepBarCount
  // final countryController = Get.put(CountryStateCityController());

  final GlobalKey<FormState> formKey = GlobalKey();

  RxString countryEmoji = ''.obs;

  final GlobalKey countryGlobalKey = GlobalKey();
  final GlobalKey stateGlobalKey = GlobalKey();
  final GlobalKey cityGlobalKey = GlobalKey();

  final TextEditingController countryController = TextEditingController();
  final TextEditingController stateController = TextEditingController();
  final TextEditingController cityController = TextEditingController();

  RxList<CountryModelDataList> countryList = <CountryModelDataList>[].obs;
  RxList<CountryModelDataList> stateList = <CountryModelDataList>[].obs;
  RxList<CountryModelDataList> cityList = <CountryModelDataList>[].obs;

  RxInt selectCityId = 0.obs;
  RxInt selectCountryId = 0.obs;
  RxInt selectStateId = 0.obs;

  Future<void> getUserCountryList() async {
        isLoading.value = true;
    final Map res = await ApiService.getUserCountryList();

    List<CountryModelDataList> countryList = <CountryModelDataList>[];

    if (res["success"]) {
      final List data = res["data"] ?? [];

      for (Map d in data) {
        countryList.add(CountryModelDataList.fromJson(d));
      }
    }

    this.countryList.assignAll(countryList);
        isLoading.value = false;
  }

  Future<void> getStateListApi(id) async {
        isLoading.value = true;
    final Map res = await ApiService.getuserStateList(id);

    List<CountryModelDataList> stateList = <CountryModelDataList>[];

    if (res["success"]) {
      final List data = res["data"] ?? [];

      for (Map d in data) {
        stateList.add(CountryModelDataList.fromJson(d));
      }
    }

    this.stateList.assignAll(stateList);
        isLoading.value = false;
  }

  Future<void> getCityListApi(id) async {
        isLoading.value = true;
    final Map res = await ApiService.getCityList(id);

    List<CountryModelDataList> cityList = <CountryModelDataList>[];

    if (res["success"]) {
      final List data = res["data"] ?? [];

      for (Map d in data) {
        cityList.add(CountryModelDataList.fromJson(d));
      }
    }

    this.cityList.assignAll(cityList);
        isLoading.value = false;
  }

  updateCountryStateCity() async {
    isLoading.value = true;

    final Map<String, dynamic> rawData = {"city_id": selectCityId.value};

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
