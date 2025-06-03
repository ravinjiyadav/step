import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:step_app/logger/app_logger.dart';
import 'package:step_app/networking/api_service.dart';
import 'package:step_app/screens/health_profile/health_profile_model/gender_health_profile_model.dart';
import 'package:step_app/screens/health_profile/health_profile_model/weight_units_model.dart';

class HealthProfileController extends GetxController {
  RxBool isLoading = false.obs;

  var selectedHeight = ''.obs;
  var selectedFeet = 0.obs;
  var selectedInch = 0.obs;
  var isHeightSelected = false.obs;

  void updateHeight(String feet, String inch) {
    selectedHeight.value = "$feet $inch";

    final numericFeet = feet.replaceAll(RegExp(r'[^0-9]'), '');
    final numericInch = inch.replaceAll(RegExp(r'[^0-9]'), '');

    final feetValue = int.tryParse(numericFeet ?? '') ?? 0;
    final inchValue = int.tryParse(numericInch ?? '') ?? 0;

    isHeightSelected.value = true;
    selectedFeet.value = feetValue;
    selectedInch.value = inchValue;

    AppLogger.logD("SelectedFeet: ${selectedFeet.value}");
    AppLogger.logD("Selected Inch: ${selectedInch.value}");
  }

  final TextEditingController dobController = TextEditingController();
  final TextEditingController weightController = TextEditingController();
  final TextEditingController heightController = TextEditingController();

  //////////////Gender Api /////////////////////////////////////////
  Rx<GenderHealthModel> genderHealthModel = GenderHealthModel().obs;
  RxList<GenderData> genderTypeList = <GenderData>[].obs;
  Rx<GenderData?> selectGenderType = Rx<GenderData?>(null);

  getGenderListApi() async {
    try {
      isLoading.value = true;

      final Map res = await ApiService.getGenderListApi();

      if (res["success"] == true) {
        final List dataList = res["data"] ?? [];
        final List<GenderData> extractedList = dataList
            .map((e) => GenderData.fromJson(e))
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
      String selectedDate = DateFormat("yyyy-MM-dd").format(picked);

      dobController.text = selectedDate;
      AppLogger.logD("Selected date: ${dobController.text}");
    }
  }
}
