import 'package:get/get.dart';
import 'package:step_app/logger/app_logger.dart';
import 'package:step_app/networking/repository/nft_box_repository.dart';
import 'package:step_app/networking/repository/notification_repository.dart';
import 'package:step_app/screens/bottomNavigation/notification/model/notification_list_model.dart';

import 'nft_box_reward_history_model.dart';

class NftBoxRewardController extends GetxController {
  RxList<NftReward> boxRewardHistory = <NftReward>[].obs;

  RxBool isLoading = false.obs;
  RxBool hasMore = true.obs;
  RxInt page = 1.obs;
  final int limit = 10;

  @override
  void onInit() {
    super.onInit();
    boxInvestmentHistory();
    AppLogger.logD("Init call");
  }

  Future<void> boxInvestmentHistory() async {
    if (isLoading.value || !hasMore.value) return;

    isLoading.value = true;

    final Map<String, dynamic> rawData = {
      "page": page.value,
      "limit": limit,
    };

    try {
      await NftBoxRepository.nftBoxRewardHistory(rawData).then((value) async {
        if (value.success == true) {
          List<NftReward> notificationList2 = value.data ?? [];
          if (notificationList2.isEmpty) {
            hasMore.value = false; // No more posts to load
          } else {
            if (notificationList2.length < 10) {
              hasMore.value = false; // No more posts to load
            }
            boxRewardHistory
                .addAll(notificationList2); // Add fetched posts to the list
            page.value++; // Increment the page for next fetch
          }
        } else {
          AppLogger.logD(value.msg ?? "");
        }
        isLoading.value = false;
      }).onError((error, stackTrace) async {
        AppLogger.logD(error.toString());
        isLoading.value = false;
        // await showdialogApiError(Constant.errorMsg);
      });
    } catch (e) {
      AppLogger.logD("Error: $e");
    } finally {
      isLoading.value = false;
    }
  }
}
