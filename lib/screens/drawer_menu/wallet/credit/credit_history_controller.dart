import 'package:get/get.dart';
import 'package:step_app/logger/app_logger.dart';
import 'package:step_app/networking/repository/nft_box_repository.dart';
import 'package:step_app/networking/repository/withdraw_wallet_repository.dart';
import 'package:step_app/screens/drawer_menu/stepRewardHistory/nft_box_reward/nft_box_reward_history_model.dart';

class CreditHistoryController extends GetxController {
  
  
  RxList<NftReward> creditRewardHistory = <NftReward>[].obs;

  RxBool isLoading = false.obs;
  RxBool hasMore = true.obs;
  RxInt page = 1.obs;
  final int limit = 10;

  @override
  void onInit() {
    super.onInit();
    creditHistoryApi();
    AppLogger.logD("Init call");
  }

  Future<void> creditHistoryApi() async {
    if (isLoading.value || !hasMore.value) return;

    isLoading.value = true;

    final Map<String, dynamic> rawData = 
    {"page": page.value, "limit": limit};

    // try {
    //   await WithdrawWalletRepository.creditHistory(rawData)
    //       .then((value) async {
    //         if (value.success == true) {
    //           List<NftReward> creditHistoryList = value.data ?? [];
    //           if (creditHistoryList.isEmpty) {
    //             hasMore.value = false; // No more posts to load
    //           } else {
    //             if (creditHistoryList.length < 10) {
    //               hasMore.value = false; // No more posts to load
    //             }
    //             creditRewardHistory.addAll(
    //               creditHistoryList,
    //             ); // Add fetched posts to the list
    //             page.value++; // Increment the page for next fetch
    //           }
    //         } else {
    //           AppLogger.logD(value.msg ?? "");
    //         }
    //         isLoading.value = false;
    //       })
    //       .onError((error, stackTrace) async {
    //         AppLogger.logD(error.toString());
    //         isLoading.value = false;
    //         // await showdialogApiError(Constant.errorMsg);
    //       });
    // } catch (e) {
    //   AppLogger.logD("Error: $e");
    // } finally {
    //   isLoading.value = false;
    // }
  }
}
