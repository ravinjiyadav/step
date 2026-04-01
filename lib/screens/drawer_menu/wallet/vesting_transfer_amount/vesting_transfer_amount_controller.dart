import 'package:get/get.dart';
import 'package:step_app/logger/app_logger.dart';
import 'package:step_app/networking/repository/withdraw_wallet_repository.dart';
import 'package:step_app/screens/drawer_menu/wallet/vesting_transfer_amount/vesting_wallet_release_history_model.dart';

class VestingTransferAmountController extends GetxController {
  RxList<History> vestingWalletHistoryList = <History>[].obs;

  Rx<WalletSummary> walletSummary = WalletSummary().obs;




  RxBool isLoading = false.obs;
  RxBool hasMore = true.obs;
  RxInt page = 1.obs;
  final int limit = 10;

  Future<void> fetchVestingWalletReleaseHistory() async {
    if (isLoading.value || !hasMore.value) return;

    AppLogger.logD("Fetch Next 2");
    isLoading.value = true;

    final Map<String, dynamic> rawData = {
      "page": page.value,
      "limit": limit,
    };

    try {
      await WithdrawWalletRepository.vestingWalletReleaseHistory(rawData)
          .then((value) async {
        if (value.success == true) {


          walletSummary.value = value.data!.walletSummary!;


          List<History> history = value.data?.history ?? [];
          if (history.isEmpty) {
            hasMore.value = false; // No more posts to load
          } else {
            if (history.length < 10) {
              hasMore.value = false; // No more posts to load
            }
            vestingWalletHistoryList
                .addAll(history); // Add fetched posts to the list
            page.value++; // Increment the page for next fetch
          }
        } else {
          AppLogger.logD(value.msg ?? "");
        }
        isLoading.value = false;
      }).onError((error, stackTrace) async {
        AppLogger.logD(error.toString());
        isLoading.value = false;
      });
    } catch (e) {
      AppLogger.logD("Error: $e");
    } finally {
      isLoading.value = false;
    }
  }

  void resetData() {
    AppLogger.logD("Reset Data");
    isLoading.value = false; // Observable boolean
    hasMore.value = true; // Observable boolean
    page = 1.obs; // Observable page counter
    vestingWalletHistoryList.value = [];
  }
}
