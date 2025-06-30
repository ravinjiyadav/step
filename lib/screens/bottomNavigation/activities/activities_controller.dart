import 'package:get/get.dart';
import 'package:step_app/logger/app_logger.dart';
import 'package:step_app/models/activity_week_static_model.dart';
import 'package:step_app/models/calculate_health_metrix.dart';
import 'package:step_app/networking/api_service.dart';
import 'package:step_app/screens/drawer_menu/edit_profile/update_health_profile_screen/update_health_profile_controller.dart';
import 'package:step_app/utilities/enum.dart';

class ActivitiesController extends GetxController {
  RxBool isLoading = false.obs;
  RxBool isHealthDataLoading = false.obs;
  RxBool isFetchOnce = false.obs;
  Rx<ActivityTab> tabSelected = ActivityTab.week.obs;
  Rx<ActivityStepAndHealthTab> tabActivitySelected =
      ActivityStepAndHealthTab.step.obs;

  RxInt id = 0.obs;

  final UpdateHealthProfileController healthProfileController = Get.put(
    UpdateHealthProfileController(),
  );

  refreshPage() async {
    await getActivityWeekMonthlyApi();
  }

  /////current year
  DateTime currentYear = DateTime.now();

  /////current week of the year Function
  int getCurrentWeekOfYear(DateTime date) {
    DateTime firstDayOfYear = DateTime(date.year, 1, 1);
    int daysDifference = date.difference(firstDayOfYear).inDays;
    return (daysDifference / 7).ceil();
  }

  /////current week of the year gett

  int get weekOfYear => getCurrentWeekOfYear(DateTime.now());

  Future<void> onClickTab(ActivityTab activityTabValue) async {
    tabSelected.value = activityTabValue;

    await getActivityWeekMonthlyApi();
  }

  Future<void> onClickActivityTab(
    ActivityStepAndHealthTab activityTabValueStepHealth,
  ) async {
    tabActivitySelected.value = activityTabValueStepHealth;
     if (!isFetchOnce.value) {
      await healthProfileController.getHealthProfileDataApi();
      await calculateHealthMetrixApi();
      isFetchOnce.value = true; 
    }
    // if (tabActivitySelected.value == ActivityStepAndHealthTab.healthMatrix) {
    //   await healthProfileController.getHealthProfileDataApi();
    //   await calculateHealthMetrixApi();
    // }
  }

  Rx<ActivityWeekMonthStaticModel> activityWeekMonthModel =
      ActivityWeekMonthStaticModel().obs;

  Future<void> getActivityWeekMonthlyApi() async {
    isLoading.value = true;

    final Map res = await ApiService.userweeklyMonthlystatistics(
      tabSelected.value,
    );

    ActivityWeekMonthStaticModel activityWeekMonthModel =
        ActivityWeekMonthStaticModel();

    if (res["success"]) {
      activityWeekMonthModel = ActivityWeekMonthStaticModel.fromMap(
        res["data"] ?? {},
        tabSelected.value,
      );
    }

    this.activityWeekMonthModel.value = activityWeekMonthModel;

    isLoading.value = false;
  }

  //////////////////////**********************  Calculate Health Metrix  **********/
  Rx<CalculateHealthMetrixModel> calculateHealthMetrix =
      CalculateHealthMetrixModel().obs;

  Future<void> calculateHealthMetrixApi() async {
    isHealthDataLoading.value = true;
    isFetchOnce.value = false;
    final Map<String, dynamic> rawData = {
      "weight": healthProfileController.getHealthProfileData.value.weight,

      // 60,
      "weightUnit":
          healthProfileController.getHealthProfileData.value.weightUnit,
      // 1,     // 2 = pound
      "feet": healthProfileController.getHealthProfileData.value.heightFeet,
      "inches": healthProfileController.getHealthProfileData.value.heightInches,
      "dob": healthProfileController.getHealthProfileData.value.dob,
      "gender": healthProfileController.getHealthProfileData.value.gender,

      //  2,
      "fitnessLevel":
          healthProfileController.getHealthProfileData.value.fitnessLevel,
      "goal": healthProfileController.getHealthProfileData.value.fitnessGoal,
    };
    AppLogger.logD("Raw Data: $rawData");

    final Map res = await ApiService.calculateHealthMetrix(rawData);

    if (res["success"] == true) {
      AppLogger.logD('success');
      calculateHealthMetrix.value = CalculateHealthMetrixModel.fromJson(res);
      update();
    } else {
      AppLogger.logD(res["msg"]);
    }
    await Future.delayed(Duration(milliseconds: 100)); // small delay helps UI
    isHealthDataLoading.value = false;
    isFetchOnce.value = true;
  }

  @override
  void dispose() {
    super.dispose();
    activityWeekMonthModel.close();
    isLoading.close();
    // isLoadingScreenShot.close();
    tabSelected.close();
    isHealthDataLoading.close();
    tabActivitySelected.close();
  }
}
