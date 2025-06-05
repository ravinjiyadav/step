import 'package:get/get.dart';
import 'package:step_app/logger/app_logger.dart';
import 'package:step_app/networking/api_service.dart';
import 'package:step_app/networking/common_show_dialogs.dart';
import 'package:step_app/routes/app_routes.dart';
import 'package:step_app/screens/health_profile/health_profile_controller.dart';
import 'package:step_app/screens/health_profile/health_profile_model/fitness_goal_model.dart';
import 'package:step_app/screens/health_profile/health_profile_model/fitness_level_model.dart';
import 'package:step_app/screens/health_profile/health_profile_model/profession_model.dart';
import 'package:step_app/utilities/app_notifier.dart';

class FitnessProfileController extends GetxController {
  RxBool isLoading = false.obs;
  final HealthProfileController healthProfileController = Get.put(
    HealthProfileController(),
  );

  // //////////////FitnessGoal Api /////////////////////////////////////////

  RxList<FitnessGoalList> fitnessGoalList = <FitnessGoalList>[].obs;
  Rx<FitnessGoalList?> selectFitnessGoalType = Rx<FitnessGoalList?>(null);

  getFitnessGoalListApi() async {
    try {
      isLoading.value = true;

      final Map res = await ApiService.fitnessGoalsListAPi();

      if (res["success"] == true) {
        final List dataList = res["data"] ?? [];
        final List<FitnessGoalList> extractedList = dataList
            .map((e) => FitnessGoalList.fromJson(e))
            .toList();
        fitnessGoalList.assignAll(extractedList);
      } else {
        AppLogger.logD("Failed to fetch gender list  ${res['msg']}");
      }
    } catch (e) {
      AppLogger.logD("Error fetching gender list: $e");
    } finally {
      isLoading.value = false;
    }
  }
  // //////////////Fitness Level Api /////////////////////////////////////////

  RxList<FitnessLevelList> fitnessLevelList = <FitnessLevelList>[].obs;
  Rx<FitnessLevelList?> selectFitnessLevelType = Rx<FitnessLevelList?>(null);

  getFitnessLevelListApi() async {
    try {
      isLoading.value = true;

      final Map res = await ApiService.fitnessLevelsListAPi();

      if (res["success"] == true) {
        final List dataList = res["data"] ?? [];
        final List<FitnessLevelList> extractedList = dataList
            .map((e) => FitnessLevelList.fromJson(e))
            .toList();
        fitnessLevelList.assignAll(extractedList);
      } else {
        AppLogger.logD("Failed to fetch gender list  ${res['msg']}");
      }
    } catch (e) {
      AppLogger.logD("Error fetching gender list: $e");
    } finally {
      isLoading.value = false;
    }
  }
  // //////////////Profession Api /////////////////////////////////////////

  RxList<ProfessionList> professionList = <ProfessionList>[].obs;
  Rx<ProfessionList?> selectProfessionType = Rx<ProfessionList?>(null);

  getProfessionListApi() async {
    try {
      isLoading.value = true;

      final Map res = await ApiService.professionsAPi();

      if (res["success"] == true) {
        final List dataList = res["data"] ?? [];
        final List<ProfessionList> extractedList = dataList
            .map((e) => ProfessionList.fromJson(e))
            .toList();
        professionList.assignAll(extractedList);
      } else {
        AppLogger.logD("Failed to fetch gender list  ${res['msg']}");
      }
    } catch (e) {
      AppLogger.logD("Error fetching gender list: $e");
    } finally {
      isLoading.value = false;
    }
  }

  bool validateWeight() {
    final String weightText = healthProfileController.weightController.text
        .trim();
    if (weightText.isEmpty) return false;

    final double? weight = double.tryParse(weightText);
    if (weight == null) return false;

    final int? selectedUnitId =
        healthProfileController.selectWeightUnit.value?.id;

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
    
    if (!validateWeight()) {
      AppNotifier.showErrorSnackBar(message: "Please enter a valid weight.");
      healthProfileController.weightController.clear();
      return;
    }
    final Map<String, dynamic> rawData = {
      "gender": healthProfileController.selectGenderType.value?.id,
      // 1,
      "dob": healthProfileController.dobController.text.trim(),
      // "2001-11-02",
      "weight": int.tryParse(
        healthProfileController.weightController.text.trim(),
      ),

      "weight_unit": healthProfileController.selectWeightUnit.value?.id,

      "height_feet": healthProfileController.selectedFeet,
      "height_inches": healthProfileController.selectedInch,
      "fitness_goal": selectFitnessGoalType.value?.id,
      "fitness_level": selectFitnessLevelType.value?.id,
      "profession": selectProfessionType.value?.id,
    };
    AppLogger.logD("Raw Data: $rawData");

    final Map res = await ApiService.healthProfileAPi(rawData);

    if (res["success"]) {
      // AppNotifier.showSuccessSnackBar(message: res["msg"]);
      Routes.bottomBarScreen();
    } else {
      AppLogger.logD(res["msg"]);
      Routes.bottomBarScreen();
    }

    isLoading.value = false;
  }
}
