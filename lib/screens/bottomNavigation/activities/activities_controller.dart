import 'package:get/get.dart';
import 'package:step_app/models/activity_week_static_model.dart';
import 'package:step_app/networking/api_service.dart';
import 'package:step_app/utilities/enum.dart';

class ActivitiesController extends GetxController {
  RxBool isLoading = false.obs;
  RxBool isLoadingScreenShot = false.obs;
  Rx<ActivityTab> tabSelected = ActivityTab.week.obs;
  Rx<ActivityStepAndHealthTab> tabActivitySelected =
      ActivityStepAndHealthTab.step.obs;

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

  resetVariable() {
    isLoading.value = false;
    isLoadingScreenShot.value = false;
    activityWeekMonthModel.value = ActivityWeekMonthStaticModel();
    tabSelected.value = ActivityTab.week;
    // amountcontroller.clear();
  }

  @override
  void dispose() {
    super.dispose();
    activityWeekMonthModel.close();
    isLoading.close();
    isLoadingScreenShot.close();
    tabSelected.close();
  }
}
