import 'package:get/get.dart';
import 'package:step_app/logger/app_logger.dart';
import 'package:step_app/models/activity_week_static_model.dart';
import 'package:step_app/models/calculate_health_metrix.dart';
import 'package:step_app/networking/api_service.dart';
import 'package:step_app/utilities/enum.dart';

class ActivitiesController extends GetxController {
  RxBool isLoading = false.obs;
  RxBool isFetchOnce = false.obs;
  Rx<ActivityTab> tabSelected = ActivityTab.week.obs;
  Rx<ActivityStepAndHealthTab> tabActivitySelected =
      ActivityStepAndHealthTab.step.obs;

  refreshPage() async {
    tabActivitySelected.value = ActivityStepAndHealthTab.step;
    await getActivityWeekMonthlyApi();
    await calculateHealthMetrixApi();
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
    if (tabSelected.value == activityTabValue) {
      return;
    }

    tabSelected.value = activityTabValue;
    await getActivityWeekMonthlyApi();
  }

  Future<void> onClickActivityTab(
    ActivityStepAndHealthTab activityTabValueStepHealth,
  ) async {
    tabActivitySelected.value = activityTabValueStepHealth;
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
    isFetchOnce.value = false;

    final Map res = await ApiService.calculateHealthMetrix();

    if (res["success"] == true) {
      AppLogger.logD('success');
      calculateHealthMetrix.value = CalculateHealthMetrixModel.fromJson(res);
      update();
    } else {
      AppLogger.logD(res["msg"]);
    }
    await Future.delayed(Duration(milliseconds: 100)); // small delay helps UI
    isFetchOnce.value = true;
  }

  @override
  void dispose() {
    super.dispose();
    activityWeekMonthModel.close();
    isLoading.close();
    tabSelected.close();
    tabActivitySelected.close();
  }
}
