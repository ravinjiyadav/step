import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:step_app/logger/app_logger.dart';
import 'package:step_app/networking/api_service.dart';
import 'package:step_app/screens/health_profile/health_profile_model/gender_health_profile_model.dart';
import 'package:step_app/screens/health_profile/health_profile_model/weight_units_model.dart';

class HealthProfileController extends GetxController {
  RxBool isLoading = false.obs;

  final TextEditingController dobController = TextEditingController();
  final TextEditingController weightController = TextEditingController();

  //////////////Gender Api /////////////////////////////////////////
  Rx<GenderHealthModel> genderHealthModel = GenderHealthModel().obs;
  RxList<Data> genderTypeList = <Data>[].obs;
  Rx<Data?> selectGenderType = Rx<Data?>(null);

  getGenderListApi() async {
    try {
      isLoading.value = true;

      final Map res = await ApiService.getGenderListApi();

      if (res["success"] == true) {
        final List dataList = res["data"] ?? [];
        final List<Data> extractedList = dataList
            .map((e) => Data.fromJson(e))
            .toList();
        genderTypeList.assignAll(extractedList);
      } else {
        AppLogger.logD("Failed to fetch gender list  ${res['msg']}");
      }
    } catch (e) {
      AppLogger.logD("Error fetching gender list: $e");
    } finally {
      isLoading.value = false;
    }
  }

  //////////////Gender Api /////////////////////////////////////////
  Rx<WeightUnitModel> weightUnitModel = WeightUnitModel().obs;
  RxList<WeightUnitsData> weightUnitList = <WeightUnitsData>[].obs;
  Rx<WeightUnitsData?> selectWeightUnit = Rx<WeightUnitsData?>(null);

  getWeightUnitsAPi() async {
    try {
      isLoading.value = true;

      final Map res = await ApiService.weightUnitsAPi();

      if (res["success"] == true) {
        final List dataList = res["data"] ?? [];
        final List<WeightUnitsData> extractedList = dataList
            .map((e) => WeightUnitsData.fromJson(e))
            .toList();
        weightUnitList.assignAll(extractedList);
      } else {
        // Handle the case where the API call was not successful
        AppLogger.logD("Failed to fetch weight units: ${res['msg']}");
      }
    } catch (e) {
      AppLogger.logD("Error fetching weight units: $e");
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
    );
    if (picked != null) {
      dobController.text = "${picked.day}/${picked.month}/${picked.year}";
      // Update the dobController with the selected date in the desired format
      dobController.text = "${picked.year}-${picked.month}-${picked.day}";
    }
  }
}
