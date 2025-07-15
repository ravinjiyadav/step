import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:step_app/logger/app_logger.dart';
import 'package:step_app/networking/api_service.dart';
import 'package:step_app/screens/drawer_menu/edit_profile/update_health_profile_screen/get_health_data_model.dart';
import 'package:step_app/screens/health_profile_setup/health_profile_model/gender_health_profile_model.dart';
import 'package:step_app/screens/health_profile_setup/health_profile_model/weight_units_model.dart';

class UserHealthProfileInfoController extends GetxController {
  RxBool isLoading = false.obs;

  final GlobalKey<FormState> formKey = GlobalKey();

  var selectedHeight = ''.obs;
  var selectedFeet = 0.obs;
  var selectedInch = 0.obs;
  var isHeightSelected = false.obs;
  int? feetValue;
  int? inchValue;

  allApiOfHealth() async {
    isLoading.value = true;
    await getHealthProfileDataApi();
    await getGenderListApi();
    await getWeightUnitsAPi();
    isLoading.value = false;
  }

  void updateHeight(String feet, String inch) {
    feet = feet.trim();
    inch = inch.trim();
    selectedHeight.value = "${feetValue ?? ''} ft ${inchValue ?? ''} inches"
        .trim(); // Show empty if null
    // Check if feet and inch are valid
    if (feet.isEmpty || inch.isEmpty) {
      // If either is empty, set values to null for API
      feetValue = null;
      inchValue = null;
      isHeightSelected.value = false; // Update selection status
    } else {
      final numericFeet = feet.replaceAll(RegExp(r'[^0-9]'), '');
      final numericInch = inch.replaceAll(RegExp(r'[^0-9]'), '');

      // Parse the numeric values
      feetValue = int.tryParse(numericFeet);
      inchValue = int.tryParse(numericInch);

      // Check if parsing was successful
      if (feetValue == null || inchValue == null) {
        feetValue = null;
        inchValue = null;
        isHeightSelected.value = false; // Update selection status
      } else {
        isHeightSelected.value = true; // Update selection status if valid
      }
    }

    // Update the observable values for UI

    selectedFeet.value = feetValue ?? 0; // Default to 0 if null
    selectedInch.value = inchValue ?? 0; // Default to 0 if null

    // Log the selected values
    AppLogger.logD("Selected Feet: ${selectedFeet.value}");
    AppLogger.logD("Selected Inch: ${selectedInch.value}");
  }

  // void updateHeight(String feet, String inch) {
  //   selectedHeight.value = "$feet $inch";

  //   final numericFeet = feet.replaceAll(RegExp(r'[^0-9]'), '');
  //   final numericInch = inch.replaceAll(RegExp(r'[^0-9]'), '');

  //   final feetValue = int.tryParse(numericFeet) ?? 0;
  //   final inchValue = int.tryParse(numericInch) ?? 0;

  //   isHeightSelected.value = true;
  //   selectedFeet.value = feetValue;
  //   selectedInch.value = inchValue;

  //   AppLogger.logD("SelectedFeet: ${selectedFeet.value}");
  //   AppLogger.logD("Selected Inch: ${selectedInch.value}");
  // }

  final TextEditingController dobController = TextEditingController();
  final TextEditingController weightController = TextEditingController();
  final TextEditingController heightController = TextEditingController();

  //////////////Gender Api /////////////////////////////////////////
  // Rx<GenderHealthModel> genderHealthModel = GenderHealthModel().obs;
  RxList<GenderDataList> genderTypeList = <GenderDataList>[].obs;
  Rx<GenderDataList?> selectGenderType = Rx<GenderDataList?>(null);
  TextEditingController genderController = TextEditingController();

  final TextEditingController unitController = TextEditingController();

  final GlobalKey genderTypeGlobalKey = GlobalKey();
  final GlobalKey unitTypeGlobalKey = GlobalKey();

  /////Get Health Profile Data
  ///
  Rx<HealthProfileData> getHealthProfileData = HealthProfileData().obs;

  Future<void> getHealthProfileDataApi() async {
    // isLoading.value = true;
    final Map res = await ApiService.getHealthProfileAPi();
    HealthProfileData getHealthProfileData = HealthProfileData();
    if (res["success"]) {
      getHealthProfileData = HealthProfileData.fromJson(res["data"] ?? {});
      update();
    }
    this.getHealthProfileData.value = getHealthProfileData;

    healthDataIntialize();
    update();

    // isLoading.value = false;
  }

  healthDataIntialize() {
    dobController.text = getHealthProfileData.value.dob ?? '';
    weightController.text = getHealthProfileData.value.weight?.toString() ?? '';
    selectedFeet.value = getHealthProfileData.value.heightFeet ?? 0;
    selectedInch.value = getHealthProfileData.value.heightInches ?? 0;
    update();
  }

  getGenderListApi() async {
    try {
      // isLoading.value = true;

      final Map res = await ApiService.getGenderListApi();

      if (res["success"] == true) {
        final List dataList = res["data"] ?? [];
        final List<GenderDataList> extractedList = dataList
            .map((e) => GenderDataList.fromJson(e))
            .toList();
        genderTypeList.assignAll(extractedList);
        final int? genderId = getHealthProfileData.value.gender;
        if (genderId != null &&
            genderId != 0 &&
            genderTypeList.any((g) => g.id == genderId)) {
          final updateGender = genderTypeList.firstWhere(
            (g) => g.id == genderId,
          );
          selectGenderType.value = updateGender;
          genderController.text = updateGender.gender ?? '';
        }
      } else {
        AppLogger.logD("Failed to Firstly fetch gender list  ${res['msg']}");
      }
    } catch (e) {
      AppLogger.logD("Error fetching gender list: $e");
    } finally {
      // isLoading.value = false;
    }
  }

  //////////////Gender Api /////////////////////////////////////////
  Rx<WeightUnitModel> weightUnitModel = WeightUnitModel().obs;
  RxList<WeightUnitsData> weightUnitList = <WeightUnitsData>[].obs;
  Rx<WeightUnitsData?> selectWeightUnit = Rx<WeightUnitsData?>(null);

  getWeightUnitsAPi() async {
    try {
      // isLoading.value = true;

      final Map res = await ApiService.weightUnitsAPi();

      if (res["success"] == true) {
        final List dataList = res["data"] ?? [];
        final List<WeightUnitsData> extractedList = dataList
            .map((e) => WeightUnitsData.fromJson(e))
            .toList();
        weightUnitList.assignAll(extractedList);
        final int? weightUnitGet = getHealthProfileData.value.weightUnit;

        if (weightUnitGet != null &&
            weightUnitGet != 0 &&
            weightUnitList.any((g) => g.id == weightUnitGet)) {
          final matchedWeightUnit = weightUnitList.firstWhere(
            (g) => g.id == weightUnitGet,
          );
          selectWeightUnit.value = matchedWeightUnit;
          unitController.text = matchedWeightUnit.unit ?? '';
          AppLogger.logD(
            "Selected WeightUnit from API: ${matchedWeightUnit.unit}",
          );
        }
      } else {
        // Handle the case where the API call was not successful
        AppLogger.logD("Failed to fetch weight units: ${res['msg']}");
      }
    } catch (e) {
      AppLogger.logD("Error fetching weight units: $e");
    } finally {
      // isLoading.value = false;
    }
  }

  Future<void> selectDate(BuildContext context) async {
    DateTime today = DateTime.now();
    today = DateTime(today.year, today.month, today.day); // Remove time part

    final DateTime earliestDate = DateTime(today.year - 120); // 120 years ago
    final DateTime maximumValidDOB = DateTime(
      today.year - 18,
      today.month,
      today.day,
    ); // Must be born before this

    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: maximumValidDOB, // Default to ~18+ years old
      firstDate: earliestDate,
      lastDate: maximumValidDOB, // Prevent selecting a date after 18 years ago
    );

    if (picked != null) {
      dobController.text = DateFormat("yyyy-MM-dd").format(picked);
      AppLogger.logD("Selected date: ${dobController.text}");
    }
  }

  //////////////////////Weight Validation
  ///
  bool validateWeight() {
    final String weightText = weightController.text.trim();

    if (weightText.isEmpty) return true;

    final double? weight = double.tryParse(weightText);

    if (weight == null || weight <= 0) {
      AppLogger.logD("Weight must be greater than 0");
      return false;
    }

    final int? selectedUnitId = selectWeightUnit.value?.id;

    if (selectedUnitId == 1 && weight > 317) {
      AppLogger.logD("Weight cannot exceed 317 kg");
      return false;
    } else if (selectedUnitId == 2 && weight > 700) {
      AppLogger.logD("Weight cannot exceed 700 pounds");
      return false;
    }

    return true;
  }
}
