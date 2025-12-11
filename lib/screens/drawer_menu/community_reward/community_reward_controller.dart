import 'package:get/get.dart';
import 'package:step_app/models/matching_bonus_model.dart';
import 'package:step_app/networking/api_service.dart';

class CommunityRewardController extends GetxController {
  RxBool isLoading = false.obs;

  RxnNum teamSize = RxnNum(0);
  RxString teamPurchase = "".obs;
  RxString totalMatchingEarning = "".obs;
  RxString businessValidity = "".obs;
  RxString userRank = "".obs;
  RxString rankRating = "".obs;
  RxBool isFreeSignup = true.obs;
  RxString communityMessage = "".obs;
  // RxnNum teamIncome = RxnNum(0);
  RxString teamIncome = ''.obs;

  @override
  void onInit() {
    super.onInit();

    getNodeListApi();
    getbonusHistoryListApi();
  }

  // node api tab - 2

  RxList<MatchingBonusTeamModel> teamList = <MatchingBonusTeamModel>[].obs;
  RxList<MatchingBonusNodeModel> nodeList = <MatchingBonusNodeModel>[].obs;

  Future<void> getNodeListApi() async {
    isLoading.value = true;

    final Map res = await ApiService.matchingteamandnodelist();

    List<MatchingBonusNodeModel> nodeList = <MatchingBonusNodeModel>[];
    List<MatchingBonusTeamModel> teamList = <MatchingBonusTeamModel>[];

    if (res["success"]) {
      final List data1 = res["data"]["nodeList"] ?? [];

      for (Map d in data1) {
        nodeList.add(MatchingBonusNodeModel.fromMap(d));
      }
      final List data2 = res["data"]["teamList"] ?? [];
      for (Map d in data2) {
        teamList.add(MatchingBonusTeamModel.fromMap(d));
      }
    }

    this.nodeList.assignAll(nodeList);
    this.teamList.assignAll(teamList);

    isLoading.value = false;
  }

  // history list tab - 3
  RxList<MatchingBonusHistoryModel> bonusHistoryList =
      <MatchingBonusHistoryModel>[].obs;
  Future<void> getbonusHistoryListApi() async {
    isLoading.value = true;

    final Map res = await ApiService.matichingBonusHistory();

    List<MatchingBonusHistoryModel> bonusHistoryList =
        <MatchingBonusHistoryModel>[];
    // num totalIncome = 0;
    if (res["success"]) {
      teamSize.value = res["data"]["statistics"]["TeamCount"] ?? 0;
      teamPurchase.value = res["data"]["statistics"]["teamPurchase"] ?? "";
      totalMatchingEarning.value = res["data"]["statistics"]["totalmatchingearning"] ?? "0";
      communityMessage.value = res["data"]["statistics"]["community_message"] ?? "";
      businessValidity.value = res["data"]["statistics"]["business_validity"] ?? "";
      userRank.value = res["data"]["statistics"]["user_rank"] ?? "";
      rankRating.value = res["data"]["statistics"]["rank_rating"] ?? "";
      teamIncome.value = res["data"]["statistics"]["totalmatchingearning"] ?? '0';
      isFreeSignup.value = res["data"]["statistics"]["free_signup"] ?? true;
      final List data = res["data"]["history"] ?? [];

      for (Map d in data) {
        MatchingBonusHistoryModel matchingBonusHistoryModel =
            MatchingBonusHistoryModel.fromMap(d);
        bonusHistoryList.add(matchingBonusHistoryModel);
        // totalIncome =
        //     totalIncome + apiPeramDouble(matchingBonusHistoryModel.usdAmount);
      }
    }

    this.bonusHistoryList.assignAll(bonusHistoryList);
    // teamIncome.value = totalIncome;

    isLoading.value = false;
  }

  @override
  void dispose() {
    super.dispose();

    isLoading.close();
    teamSize.close();
    teamPurchase.close();
    teamIncome.close();
    teamList.close();
    nodeList.close();
    bonusHistoryList.close();
  }
}
