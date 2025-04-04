import 'package:get/get.dart';
import 'package:step_app/logger/app_logger.dart';
import 'package:step_app/networking/repository/nft_box_repository.dart';

import 'nft_box_history_model.dart';

class NftBoxHistoryController extends GetxController {
  RxList<NftHistory> boxHistory = <NftHistory>[].obs;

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

    AppLogger.logD("Fetch Next 2");
    isLoading.value = true;

    final Map<String, dynamic> rawData = {
      "page": page.value,
      "limit": limit,
    };

    try {
      await NftBoxRepository.boxInvestmentHistory(rawData).then((value) async {
        if (value.success == true) {
          List<NftHistory> notificationList2 = value.data?.history ?? [];
          if (notificationList2.isEmpty) {
            hasMore.value = false; // No more posts to load
          } else {
            if (notificationList2.length < 10) {
              hasMore.value = false; // No more posts to load
            }
            boxHistory
                .addAll(notificationList2); // Add fetched posts to the list
            page.value++; // Increment the page for next fetch
          }
        } else {
          AppLogger.logD(value.msg ?? "");
          //  await showdialogApiError(value.msg ?? "");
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
