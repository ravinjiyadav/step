import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:step_app/logger/app_logger.dart';
import 'package:step_app/networking/api_service.dart';
import 'package:step_app/routes/app_routes.dart';
import 'package:step_app/screens/drawer_menu/edit_profile/update_health_profile_screen/get_health_data_model.dart';
import 'package:step_app/screens/health_profile_setup/health_profile_model/fitness_goal_model.dart';
import 'package:step_app/screens/health_profile_setup/health_profile_model/fitness_level_model.dart';
import 'package:step_app/screens/health_profile_setup/health_profile_model/gender_health_profile_model.dart';
import 'package:step_app/screens/health_profile_setup/health_profile_model/profession_model.dart';
import 'package:step_app/screens/health_profile_setup/health_profile_model/weight_units_model.dart';
import 'package:step_app/utilities/app_notifier.dart';

class UpdateHealthProfileController extends GetxController {
  RxBool isLoading = false.obs;
  RxBool isButtonLoading = false.obs;
  RxBool isSaveEnabled = false.obs;

  var selectedHeight = ''.obs;
  var selectedFeet = 0.obs;
  var selectedInch = 0.obs;
  var isHeightSelected = false.obs;

  int? feetValue;
  int? inchValue;

  final TextEditingController genderController = TextEditingController();
  final TextEditingController unitController = TextEditingController();
  final TextEditingController dobController = TextEditingController();
  final TextEditingController weightController = TextEditingController();
  final TextEditingController heightController = TextEditingController();
  final TextEditingController professionController = TextEditingController();
  final TextEditingController fitnessLevelController = TextEditingController();
  final TextEditingController fitnessGoalControler = TextEditingController();

  final GlobalKey genderTypeGlobalKey = GlobalKey();
  final GlobalKey unitTypeGlobalKey = GlobalKey();
  final GlobalKey professionTypeGlobalKey = GlobalKey();
  final GlobalKey fitnessLevelKey = GlobalKey();
  final GlobalKey fitnessGoalKey = GlobalKey();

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
    dobController.text = getHealthProfileData.value.dob ?? '';
    weightController.text = getHealthProfileData.value.weight?.toString() ?? '';
    selectedFeet.value = getHealthProfileData.value.heightFeet ?? 0;
    selectedInch.value = getHealthProfileData.value.heightInches ?? 0;
    update();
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

  //////////////Gender Api /////////////////////////////////////////
  Rx<GenderHealthModel> genderHealthModel = GenderHealthModel().obs;
  // RxList<GenderData> genderTypeList = <GenderData>[].obs;
  RxList<GenderDataList> genderTypeList1 = <GenderDataList>[].obs;
  // Rx<GenderData?> selectGenderType = Rx<GenderData?>(null);
  Rx<GenderDataList?> selectGenderType1 = Rx<GenderDataList?>(null);
  // RxList<ReminderMessageList> messageTypesList = <ReminderMessageList>[].obs;
  // Rx<ReminderMessageList?> selectMessageType = Rx<ReminderMessageList?>(null);

  getGenderListApi() async {
    try {
      final Map res = await ApiService.getGenderListApi();
      if (res["success"] == true) {
        final List dataList = res["data"] ?? [];
        final List<GenderDataList> extractedList = dataList
            .map((e) => GenderDataList.fromJson(e))
            .toList();
        genderTypeList1.assignAll(extractedList);
        final int? genderIdFromProfile = getHealthProfileData.value.gender;
        if (genderIdFromProfile != null &&
            genderIdFromProfile != 0 &&
            genderTypeList1.any((g) => g.id == genderIdFromProfile)) {
          final matchedGender = genderTypeList1.firstWhere(
            (g) => g.id == genderIdFromProfile,
          );
          selectGenderType1.value = matchedGender;
          genderController.text = matchedGender.gender ?? '';
          AppLogger.logD("Selected Gender from API: ${matchedGender.gender}");
        }
      } else {
        AppLogger.logD("Failed to fetch gender list  ${res['msg']}");
      }
    } catch (e) {
      AppLogger.logD("Error fetching gender list: $e");
    } finally {}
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
          unitController.text = matchedWeightUnit.unit ?? '';
          AppLogger.logD(
            "Selected WeightUnit from API: ${matchedWeightUnit.unit}",
          );
        }
      } else {
        AppLogger.logD("Failed to fetch weight units: ${res['msg']}");
      }
    } catch (e) {
      AppLogger.logD("Error fetching weight units: $e");
    } finally {}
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
      checkIfDataChanged();
      AppLogger.logD("Selected date: ${dobController.text}");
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
          fitnessGoalControler.text = matchedFitnessGoal.goal ?? '';
          AppLogger.logD("Selected Goal from API: ${matchedFitnessGoal.goal}");
        }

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
          fitnessLevelController.text = matchedFitnessLevel.fitnessLevel ?? '';
          AppLogger.logD(
            "Selected Level from API: ${matchedFitnessLevel.fitnessLevel}",
          );
        }
      } else {
        AppLogger.logD("Failed to fetch FitnessLevelList  ${res['msg']}");
      }
    } catch (e) {
      AppLogger.logD("Error fetchingFitnessLevelList: $e");
    } finally {}
  }
  // //////////////Profession Api /////////////////////////////////////////

  RxList<ProfessionList> professionList = <ProfessionList>[].obs;
  Rx<ProfessionList?> selectProfessionType = Rx<ProfessionList?>(null);

  getProfessionListApi() async {
    try {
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
          professionController.text = matchedProfession.profession ?? '';
          AppLogger.logD(
            "Selected Level from API: ${matchedProfession.profession}",
          );
        }
      } else {
        AppLogger.logD("Failed to Professional list  ${res['msg']}");
      }
    } catch (e) {
      AppLogger.logD("Error fetching gender list: $e");
    } finally {}
  }

  //////////////Weight Validation and Sending Data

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

  Map<String, dynamic> getOriginalHealthData() {
    return {
      "gender": getHealthProfileData.value.gender,
      "dob": getHealthProfileData.value.dob?.trim() ?? '',
      "weight": getHealthProfileData.value.weight ?? '',
      "weight_unit": getHealthProfileData.value.weightUnit,
      "height_feet": getHealthProfileData.value.heightFeet,
      "height_inches": getHealthProfileData.value.heightInches,
      "fitness_goal": getHealthProfileData.value.fitnessGoal,
      "fitness_level": getHealthProfileData.value.fitnessLevel,
      "profession": getHealthProfileData.value.profession,
    };
  }

  Map<String, dynamic> normalize(Map<String, dynamic> data) {
    return data.map((key, value) {
      // Treat both null and empty string as null
      if (value == null || value.toString().trim().isEmpty) {
        return MapEntry(key, null);
      }
      return MapEntry(key, value.toString().trim());
    });
  }

  // void debugDiff(Map<String, dynamic> a, Map<String, dynamic> b) {
  //   for (var key in a.keys) {
  //     if ('${a[key]}' != '${b[key]}') {
  //       print('❌ Field changed: $key → old: ${b[key]} | new: ${a[key]}');
  //     }
  //   }
  // }

  Future<void> sendAllData() async {
    isButtonLoading.value = true;

    // ✅ Validation checks
    if (weightController.text.isNotEmpty && selectWeightUnit.value == null) {
      AppNotifier.showErrorSnackBar(message: "Please select a weight unit.");
      isButtonLoading.value = false;
      return;
    }
    if (selectWeightUnit.value != null && weightController.text.isEmpty) {
      AppNotifier.showErrorSnackBar(message: "Please enter a weight.");
      isButtonLoading.value = false;
      return;
    }
    if (!validateWeight()) {
      AppNotifier.showErrorSnackBar(message: "Please enter a valid weight.");
      weightController.clear();
      isButtonLoading.value = false;
      return;
    }

    // // ✅ Build current form data for comparison (all as strings)
    // final Map<String, dynamic> currentFormData = {
    //   "gender": selectGenderType1.value?.id,
    //   "dob": dobController.text.trim(),
    //   "weight": weightController.text.trim(),
    //   "weight_unit": selectWeightUnit.value?.id,
    //   "height_feet": feetValue,
    //   "height_inches": inchValue,
    //   "fitness_goal": selectFitnessGoalType.value?.id,
    //   "fitness_level": selectFitnessLevelType.value?.id,
    //   "profession": selectProfessionType.value?.id,
    // };

    // final originalData = getOriginalHealthData();

    // final isEqual = const DeepCollectionEquality().equals(
    //   normalize(currentFormData),
    //   normalize(originalData),
    // );

    // // ✅ Skip API if nothing changed
    // if (isEqual) {
    //   AppNotifier.showInfoSnackBar(message: "No changes detected.");
    //   isButtonLoading.value = false;
    //   return;
    // }

    // // ✅ Optional: show what's changed
    // debugDiff(normalize(currentFormData), normalize(originalData));

    // ✅ Prepare final payload (int/nullable-safe)
    final Map<String, dynamic> finalPayload = {
      "gender": selectGenderType1.value?.id,
      "dob": dobController.text.trim(),
      "weight": int.tryParse(weightController.text.trim()),
      "weight_unit": selectWeightUnit.value?.id,
      "height_feet": feetValue,
      "height_inches": inchValue,
      "fitness_goal": selectFitnessGoalType.value?.id,
      "fitness_level": selectFitnessLevelType.value?.id,
      "profession": selectProfessionType.value?.id,
    };

    // ✅ Submit to API
    final Map res = await ApiService.healthProfileAPi(finalPayload);

    if (res["success"] == true) {
      AppNotifier.showSuccessSnackBar(message: res["msg"]);
      Routes.bottomBarScreen();
    } else {
      AppLogger.logD(res["msg"]);
    }

    isButtonLoading.value = false;

    checkIfDataChanged();
  }

  void checkIfDataChanged() {
    final currentFormData = {
      "gender": selectGenderType1.value?.id,
      "dob": dobController.text.trim(),
      "weight": weightController.text.trim(),
      "weight_unit": selectWeightUnit.value?.id,
      "height_feet": feetValue,
      "height_inches": inchValue,
      "fitness_goal": selectFitnessGoalType.value?.id,
      "fitness_level": selectFitnessLevelType.value?.id,
      "profession": selectProfessionType.value?.id,
    };

    final originalData = getOriginalHealthData();

    final isEqual = const DeepCollectionEquality().equals(
      normalize(currentFormData),
      normalize(originalData),
    );

    isSaveEnabled.value = !isEqual;
  }

 
  // Future<void> sendAllData() async {
  //   isButtonLoading.value = true;

  //   if (weightController.text.isNotEmpty && selectWeightUnit.value == null) {
  //     AppNotifier.showErrorSnackBar(message: "Please select a weight unit.");
  //     isButtonLoading.value = false;
  //     return;
  //   }
  //   if (selectWeightUnit.value != null && weightController.text.isEmpty) {
  //     AppNotifier.showErrorSnackBar(message: "Please enter a weight.");
  //     isButtonLoading.value = false;
  //     return;
  //   }
  //   if (!validateWeight()) {
  //     AppNotifier.showErrorSnackBar(message: "Please enter a valid weight.");
  //     weightController.clear();
  //     isButtonLoading.value = false;
  //     return;
  //   }
  //   final Map<String, dynamic> rawData = {
  //     "gender": selectGenderType1.value?.id,

  //     "dob": dobController.text.trim(),

  //     "weight": int.tryParse(weightController.text.trim()),

  //     "weight_unit": selectWeightUnit.value?.id,

  //     "height_feet": feetValue,
  //     "height_inches": inchValue,
  //     "fitness_goal": selectFitnessGoalType.value?.id,

  //     "fitness_level": selectFitnessLevelType.value?.id,
  //     "profession": selectProfessionType.value?.id,
  //   };
  //   AppLogger.logD("Raw Data: $rawData");

  //   final Map res = await ApiService.healthProfileAPi(rawData);

  //   if (res["success"]) {
  //     AppNotifier.showSuccessSnackBar(message: res["msg"]);
  //     Routes.bottomBarScreen();
  //   } else {
  //     AppLogger.logD(res["msg"]);
  //   }
  //   isButtonLoading.value = false;
  // }
}
