import 'package:get/get.dart';
import 'package:step_app/models/step_reawrd_history_model.dart';
import 'package:step_app/networking/network_calls.dart';

class StepRewardHistoryController extends GetxController {
  RxBool isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();

    getStepRewardHistoryApi();
  }

  refreshPage() {
    getStepRewardHistoryApi();
  }

  RxList<StepRewardHistoryModel> stepRewardHistoryList =
      <StepRewardHistoryModel>[].obs;
  Future<void> getStepRewardHistoryApi() async {
    isLoading.value = true;

    final Map res = await NetworkCalls.steprewardhistory();

    List<StepRewardHistoryModel> stepRewardHistoryList = [];

    if (res["success"]) {
      final List data = res["data"] ?? [];
      for (Map d in data) {
        stepRewardHistoryList.add(StepRewardHistoryModel.fromMap(d));
      }
    }

    this.stepRewardHistoryList.assignAll(stepRewardHistoryList);

    isLoading.value = false;
  }

  resetVariable() {
    isLoading.value = false;
  }

  @override
  void dispose() {
    super.dispose();

    isLoading.close();
    stepRewardHistoryList.close();
  }
}
