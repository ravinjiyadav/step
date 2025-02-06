import 'package:get/get.dart';
import 'package:step_app/models/leaderboard_model.dart';
import 'package:step_app/networking/network_calls.dart';

class LeaderBoardController extends GetxController {
  RxBool isLoading = false.obs;

  // @override
  // void onInit() {
  //   super.onInit();
  //   getLeaderBoardListApi();
  // }

  refreshPage() async {
    await getLeaderBoardListApi();
  }

  RxList<LeaderBoardModel> leaderboardList = <LeaderBoardModel>[].obs;

  Future<void> getLeaderBoardListApi() async {
    isLoading.value = true;

    final Map res = await NetworkCalls.getleaderboard();

    List<LeaderBoardModel> leaderboardList = <LeaderBoardModel>[];

    if (res["success"]) {
      final List data = res["data"] ?? [];

      for (Map d in data) {
        leaderboardList.add(LeaderBoardModel.fromMap(d));
      }
    }

    this.leaderboardList.assignAll(leaderboardList);

    isLoading.value = false;
  }

  @override
  void dispose() {
    super.dispose();
    isLoading.close();
    leaderboardList.close();
  }
}
