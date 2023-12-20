import 'package:get/get.dart';
import 'package:step_app/models/activity_week_static_model.dart';
import 'package:step_app/networking/network_calls.dart';
import 'package:step_app/utilities/enum.dart';

class ActivitiesController extends GetxController {
  RxBool isLoading = false.obs;
  RxBool isLoadingScreenShot = false.obs;
  Rx<ActivityTab> tabSelected = ActivityTab.week.obs;

  refreshPage() async {
    print('run1a');
    await getActivityWeekMonthlyApi();
  }

  Future<void> onClickTab(ActivityTab activityTabValue) async {
    tabSelected.value = activityTabValue;

    await getActivityWeekMonthlyApi();
  }

  Rx<ActivityWeekMonthStaticModel> activityWeekMonthModel =
      ActivityWeekMonthStaticModel().obs;

  Future<void> getActivityWeekMonthlyApi() async {
    isLoading.value = true;

    final Map res =
        await NetworkCalls.userweeklyMonthlystatistics(tabSelected.value);

    ActivityWeekMonthStaticModel activityWeekMonthModel =
        ActivityWeekMonthStaticModel();

    if (res["success"]) {
      activityWeekMonthModel = ActivityWeekMonthStaticModel.fromMap(
          res["data"] ?? {}, tabSelected.value);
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
