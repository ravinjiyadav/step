import 'package:get/get.dart';
import 'package:step_app/models/reward_level_model.dart';
import 'package:step_app/networking/network_calls.dart';

class RewardlevelController extends GetxController {
  RxBool isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();

    getNodeListApi();
  }

  RxList<RewardLevelModel> rewardLevelList = <RewardLevelModel>[].obs;
  Future<void> getNodeListApi() async {
    isLoading.value = true;

    final Map res = await NetworkCalls.showsteplevelreward();

    List<RewardLevelModel> rewardLevelList = <RewardLevelModel>[];

    if (res["success"]) {
      final List data = res["data"] ?? [];

      for (Map d in data) {
        rewardLevelList.add(RewardLevelModel.fromMap(d));
      }
    }

    this.rewardLevelList.assignAll(rewardLevelList);

    isLoading.value = false;
  }
}
