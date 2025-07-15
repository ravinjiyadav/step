import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:step_app/logger/app_logger.dart';
import 'package:step_app/networking/api_service.dart';
import 'package:step_app/routes/app_routes.dart';
import 'package:step_app/screens/drawer_menu/edit_profile/update_health_profile_screen/get_health_data_model.dart';
import 'package:step_app/screens/health_profile_setup/user_health_profile_info/user_health_profile_info_controller.dart';
import 'package:step_app/screens/health_profile_setup/health_profile_model/fitness_goal_model.dart';
import 'package:step_app/screens/health_profile_setup/health_profile_model/fitness_level_model.dart';
import 'package:step_app/screens/health_profile_setup/health_profile_model/profession_model.dart';
import 'package:step_app/utilities/app_notifier.dart';

class LifeStyleGoalController extends GetxController {
  RxBool isLoading = false.obs;
  RxBool isButtonLoading = false.obs;
  final UserHealthProfileInfoController healthProfileController = Get.put(
    UserHealthProfileInfoController(),
  );

  allApiLifeStyle() async {
    isLoading.value = true;
    // await getHealthProfileDataApi();
    await getFitnessGoalListApi();
    await getFitnessLevelListApi();
    await getProfessionListApi();
    isLoading.value = false;
  }

  // //////////////FitnessGoal Api /////////////////////////////////////////

  final GlobalKey<FormState> formKey = GlobalKey();
  RxList<FitnessGoalList> fitnessGoalList = <FitnessGoalList>[].obs;
  Rx<FitnessGoalList?> selectFitnessGoalType = Rx<FitnessGoalList?>(null);

  final TextEditingController professionController = TextEditingController();
  final TextEditingController fitnessLevelController = TextEditingController();
  final TextEditingController fitnessGoalControler = TextEditingController();
  final GlobalKey professionTypeGlobalKey = GlobalKey();
  final GlobalKey fitnessLevelKey = GlobalKey();
  final GlobalKey fitnessGoalKey = GlobalKey();

  /////Get Health Profile Data
  ///
  // Rx<HealthProfileData> getHealthProfileData = HealthProfileData().obs;

  // Future<void> getHealthProfileDataApi() async {
  //   // isLoading.value = true;
  //   final Map res = await ApiService.getHealthProfileAPi();
  //   HealthProfileData getHealthProfileData = HealthProfileData();
  //   if (res["success"]) {
  //     getHealthProfileData = HealthProfileData.fromJson(res["data"] ?? {});
  //     update();
  //   }
  //   this.getHealthProfileData.value = getHealthProfileData;
  //   update();

  //   // isLoading.value = false;
  // }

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
        final int? fitnessGoal =
            healthProfileController.getHealthProfileData.value.fitnessGoal;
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
      } else {
        AppLogger.logD("Failed to fetch Fitness list  ${res['msg']}");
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
        final int? fitnessLevel =
            healthProfileController.getHealthProfileData.value.fitnessLevel;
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
        AppLogger.logD("Failed to fetch gender list  ${res['msg']}");
      }
    } catch (e) {
      AppLogger.logD("Error fetching gender list: $e");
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
        final int? profession =
            healthProfileController.getHealthProfileData.value.profession;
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
        AppLogger.logD("Failed to fetch profession list  ${res['msg']}");
      }
    } catch (e) {
      AppLogger.logD("Error fetching gender list: $e");
    } finally {
      // isLoading.value = false;
    }
  }

  Future<void> sendAllData() async {
    try {
      isButtonLoading.value = true;

      final Map<String, dynamic> rawData = {
        "gender": healthProfileController.selectGenderType.value?.id,
        // 1,
        "dob": healthProfileController.dobController.text.trim(),
        // "2001-11-02",
        "weight": healthProfileController.weightController.text.trim(),

        "weight_unit": healthProfileController.selectWeightUnit.value?.id,

        "height_feet": healthProfileController.feetValue,
        "height_inches": healthProfileController.inchValue,
        "fitness_goal": selectFitnessGoalType.value?.id,
        "fitness_level": selectFitnessLevelType.value?.id,
        "profession": selectProfessionType.value?.id,
      };
      AppLogger.logD("Raw Data: $rawData");

      final Map res = await ApiService.healthProfileAPi(rawData);

      if (res["success"]) {
        AppNotifier.showSuccessSnackBar(message: res["msg"]);
        if (healthProfileController.getHealthProfileData.value.cityAdded ==
            false) {
          Routes.profileInfoCountry();
        } else {
          Routes.bottomBarScreen();
        }
      } else {
        AppLogger.logD(res["msg"]);
        // Routes.profileInfoCountry();
        // Routes.bottomBarScreen();
      }
    } catch (e) {
      AppLogger.logD("Error sending data: $e");
    } finally {
      isButtonLoading.value = false;
    }
  }
}
