import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:step_app/logger/app_logger.dart';
import 'package:step_app/networking/api_service.dart';
import 'package:step_app/routes/app_routes.dart';
import 'package:step_app/screens/drawer_menu/edit_profile/update_health_profile_screen/get_health_data_model.dart';
import 'package:step_app/screens/health_profile/health_profile_model/fitness_goal_model.dart';
import 'package:step_app/screens/health_profile/health_profile_model/fitness_level_model.dart';
import 'package:step_app/screens/health_profile/health_profile_model/gender_health_profile_model.dart';
import 'package:step_app/screens/health_profile/health_profile_model/profession_model.dart';
import 'package:step_app/screens/health_profile/health_profile_model/weight_units_model.dart';
import 'package:step_app/utilities/app_notifier.dart';

class UpdateHealthProfileController extends GetxController {
  RxBool isLoading = false.obs;
  RxBool isButtonLoading = false.obs;

  var selectedHeight = ''.obs;
  var selectedFeet = 0.obs;
  var selectedInch = 0.obs;
  var isHeightSelected = false.obs;

  int? feetValue;
  int? inchValue;

  // When sending to the API

  // Send heightData to your API

  final TextEditingController dobController = TextEditingController();
  final TextEditingController weightController = TextEditingController();
  final TextEditingController heightController = TextEditingController();

  allApi() async {
    isLoading.value = true;
    healthDataIntialize();
    await getHealthProfileDataApi();
    await getGenderListApi();
    await getWeightUnitsAPi();
    await getFitnessGoalListApi();
    await getFitnessLevelListApi();
    await getProfessionListApi();
    isLoading.value = false;
  }

  healthDataIntialize() {
    // selectGenderType.value = genderTypeList.firstWhereOrNull(
    //   (gender) => gender.id == getHealthProfileData.value.gender,
    // );
    dobController.text = getHealthProfileData.value.dob ?? '';
    weightController.text = getHealthProfileData.value.weight?.toString() ?? '';
    selectedFeet.value = getHealthProfileData.value.heightFeet ?? 0;
    selectedInch.value = getHealthProfileData.value.heightInches ?? 0;
    update();
  }

  void updateHeight(String feet, String inch) {
    feet = feet.trim();
    inch = inch.trim();
    selectedHeight.value = "${feetValue ?? ''}ft ${inchValue ?? ''}inches"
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

  /////Get Health Profile Data
  ///
  Rx<HealthProfileData> getHealthProfileData = HealthProfileData().obs;

  Future<void> getHealthProfileDataApi() async {
    isLoading.value = true;
    final Map res = await ApiService.getHealthProfileAPi();
    HealthProfileData getHealthProfileData = HealthProfileData();
    if (res["success"]) {
      getHealthProfileData = HealthProfileData.fromJson(res["data"] ?? {});
      update();
    }
    this.getHealthProfileData.value = getHealthProfileData;
    // await getGenderListApi();
    // await getWeightUnitsAPi();
    // await getFitnessGoalListApi();
    // await getFitnessLevelListApi();
    // await getProfessionListApi();
    healthDataIntialize();
    update();

    isLoading.value = false;
  }

  //////////////Gender Api /////////////////////////////////////////
  Rx<GenderHealthModel> genderHealthModel = GenderHealthModel().obs;
  RxList<GenderData> genderTypeList = <GenderData>[].obs;
  Rx<GenderData?> selectGenderType = Rx<GenderData?>(null);

  getGenderListApi() async {
    try {
      // isLoading.value = true;
      final Map res = await ApiService.getGenderListApi();
      if (res["success"] == true) {
        final List dataList = res["data"] ?? [];
        final List<GenderData> extractedList = dataList
            .map((e) => GenderData.fromJson(e))
            .toList();
        genderTypeList.assignAll(extractedList);
        final int? genderIdFromProfile = getHealthProfileData.value.gender;
        if (genderIdFromProfile != null &&
            genderIdFromProfile != 0 &&
            genderTypeList.any((g) => g.id == genderIdFromProfile)) {
          final matchedGender = genderTypeList.firstWhere(
            (g) => g.id == genderIdFromProfile,
          );
          selectGenderType.value = matchedGender;
          AppLogger.logD("Selected Gender from API: ${matchedGender.gender}");
        }
        //  else {
        //   selectGenderType.value =
        //       null;

        // }
      } else {
        AppLogger.logD("Failed to fetch gender list  ${res['msg']}");
      }
    } catch (e) {
      AppLogger.logD("Error fetching gender list: $e");
    } finally {
      // isLoading.value = false;
    }
  }

  //////////////Weight Unit Api /////////////////////////////////////////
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
          AppLogger.logD(
            "Selected WeightUnit from API: ${matchedWeightUnit.unit}",
          );
        }
        //  else {
        //   selectWeightUnit.value =
        //       null;
        // }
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
    final DateTime today = DateTime.now();
    final DateTime earliestDate = DateTime(today.year - 120); // 120 years ago

    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: today.subtract(
        Duration(days: 365 * 25),
      ), // default: ~25 years ago
      firstDate: earliestDate,
      lastDate: today,
    );

    if (picked != null) {
      String selectedDate = DateFormat("yyyy-MM-dd").format(picked);
      dobController.text = selectedDate;
      AppLogger.logD("Selected date: $selectedDate");
    }
  }

  // //////////////FitnessGoal Api /////////////////////////////////////////

  RxList<FitnessGoalList> fitnessGoalList = <FitnessGoalList>[].obs;
  Rx<FitnessGoalList?> selectFitnessGoalType = Rx<FitnessGoalList?>(null);

  getFitnessGoalListApi() async {
    try {
      // isLoading.value = true;

      final Map res = await ApiService.fitnessGoalsListAPi();

      if (res["success"] == true) {
        final List dataList = res["data"] ?? [];
        final List<FitnessGoalList> extractedList = dataList
            .map((e) => FitnessGoalList.fromJson(e))
            .toList();
        fitnessGoalList.assignAll(extractedList);
        final int? fitnessGoal = getHealthProfileData.value.fitnessGoal;
        if (fitnessGoal != null &&
            fitnessGoal != 0 &&
            fitnessGoalList.any((g) => g.id == fitnessGoal)) {
          final matchedFitnessGoal = fitnessGoalList.firstWhere(
            (g) => g.id == fitnessGoal,
          );
          selectFitnessGoalType.value = matchedFitnessGoal;
          AppLogger.logD("Selected Goal from API: ${matchedFitnessGoal.goal}");
        }
        // else {
        //   selectFitnessGoalType.value =
        //       null;
        // }

        ////////////////Get data
      } else {
        AppLogger.logD("Failed to fetch fitnessGoal list  ${res['msg']}");
      }
    } catch (e) {
      AppLogger.logD("Error fetching gender list: $e");
    } finally {
      // isLoading.value = false;
    }
  }
  // //////////////Fitness Level Api /////////////////////////////////////////

  RxList<FitnessLevelList> fitnessLevelList = <FitnessLevelList>[].obs;
  Rx<FitnessLevelList?> selectFitnessLevelType = Rx<FitnessLevelList?>(null);

  getFitnessLevelListApi() async {
    try {
      // isLoading.value = true;

      final Map res = await ApiService.fitnessLevelsListAPi();

      if (res["success"] == true) {
        final List dataList = res["data"] ?? [];
        final List<FitnessLevelList> extractedList = dataList
            .map((e) => FitnessLevelList.fromJson(e))
            .toList();
        fitnessLevelList.assignAll(extractedList);
        final int? fitnessLevel = getHealthProfileData.value.fitnessLevel;
        if (fitnessLevel != null &&
            fitnessLevel != 0 &&
            fitnessLevelList.any((g) => g.id == fitnessLevel)) {
          final matchedFitnessLevel = fitnessLevelList.firstWhere(
            (g) => g.id == fitnessLevel,
          );
          selectFitnessLevelType.value = matchedFitnessLevel;
          AppLogger.logD(
            "Selected Level from API: ${matchedFitnessLevel.fitnessLevel}",
          );
        }
        // else {
        //   selectFitnessLevelType.value =
        //       null;
        // }
      } else {
        AppLogger.logD("Failed to fetch FitnessLevelList  ${res['msg']}");
      }
    } catch (e) {
      AppLogger.logD("Error fetchingFitnessLevelList: $e");
    } finally {
      // isLoading.value = false;
    }
  }
  // //////////////Profession Api /////////////////////////////////////////

  RxList<ProfessionList> professionList = <ProfessionList>[].obs;
  Rx<ProfessionList?> selectProfessionType = Rx<ProfessionList?>(null);

  getProfessionListApi() async {
    try {
      // isLoading.value = true;

      final Map res = await ApiService.professionsAPi();

      if (res["success"] == true) {
        final List dataList = res["data"] ?? [];
        final List<ProfessionList> extractedList = dataList
            .map((e) => ProfessionList.fromJson(e))
            .toList();
        professionList.assignAll(extractedList);
        final int? profession = getHealthProfileData.value.profession;
        if (profession != null &&
            profession != 0 &&
            professionList.any((g) => g.id == profession)) {
          final matchedProfession = professionList.firstWhere(
            (g) => g.id == profession,
          );
          selectProfessionType.value = matchedProfession;
          AppLogger.logD(
            "Selected Level from API: ${matchedProfession.profession}",
          );
        }
        // else {
        //   selectProfessionType.value =
        //       null; // or GenderData(id: 0, gender: 'Select Gender') if needed
        //   AppLogger.logD("No valid gender selected from profile");
        // }
      } else {
        AppLogger.logD("Failed to fetch gender list  ${res['msg']}");
      }
    } catch (e) {
      AppLogger.logD("Error fetching gender list: $e");
    } finally {
      // isLoading.value = false;
    }
  }

  //////////////Weight Validation and Sending Data
  bool validateWeight() {
    final String weightText = weightController.text.trim();
    if (weightText.isEmpty) return false;

    final double? weight = double.tryParse(weightText);
    if (weight == null) return false;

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

  Future<void> sendAllData() async {
    isButtonLoading.value = true;
    if (!validateWeight()) {
      AppNotifier.showErrorSnackBar(message: "Please enter a valid weight.");
      weightController.clear();
      isButtonLoading.value = false;
      return;
    }
    final Map<String, dynamic> rawData = {
      "gender": selectGenderType.value?.id,
      // 1,
      "dob": dobController.text.trim(),
      // "2001-11-02",
      "weight": int.tryParse(weightController.text.trim()),
      // "70",
      "weight_unit": selectWeightUnit.value?.id,
      //1
      "height_feet": feetValue,
      "height_inches": inchValue,
      "fitness_goal": selectFitnessGoalType.value?.id,
      //1
      "fitness_level": selectFitnessLevelType.value?.id,
      "profession": selectProfessionType.value?.id,
    };
    AppLogger.logD("Raw Data: $rawData");

    final Map res = await ApiService.healthProfileAPi(rawData);

    if (res["success"]) {
      AppNotifier.showSuccessSnackBar(message: res["msg"]);
      Routes.bottomBarScreen();
    } else {
      AppLogger.logD(res["msg"]);
      // Routes.bottomBarScreen();
    }
    isButtonLoading.value = false;
  }
}
