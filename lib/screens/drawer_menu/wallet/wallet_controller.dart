import 'package:get/get.dart';
import 'package:step_app/models/wallet_deposit_withdraw_history_model.dart';
import 'package:step_app/models/wallet_statistics_model.dart';
import 'package:step_app/networking/network_calls.dart';
import 'package:step_app/networking/uitil_function.dart';
import 'package:step_app/utilities/common_method.dart';

class WalletController extends GetxController {
  String text = "0x54fee345d9d0c10b946101f758e6e3c6c4a";

  RxBool isLoading = false.obs;
  RxBool isLoadingTranfer = false.obs;

  @override
  void onInit() {
    super.onInit();

    getWalletStaticsApi();
    getWalletHistoryListApi();
  }

  refreshPage() async {
    getWalletStaticsApi();
    getWalletHistoryListApi();
  }

  Rx<WalletStatisticsModel> walletStatisticsMap = WalletStatisticsModel().obs;
  Future<void> getWalletStaticsApi() async {
    // isLoading.value = true;

    final Map res = await NetworkCalls.walletStatistics();

    WalletStatisticsModel walletStatisticsMap = WalletStatisticsModel();

    if (res["success"]) {
      walletStatisticsMap = WalletStatisticsModel.fromMap(res["data"] ?? {});
    }

    this.walletStatisticsMap.value = walletStatisticsMap;

    isLoading.value = false;
  }

  RxList<WalletHistoryDepoWithModel> walletHistoryDepoWithList =
      <WalletHistoryDepoWithModel>[].obs;
  Future<void> getWalletHistoryListApi() async {
    isLoading.value = true;

    final Map res = await NetworkCalls.depositwithdrwalhistory();

    List<WalletHistoryDepoWithModel> walletHistoryDepoWithList =
        <WalletHistoryDepoWithModel>[];

    if (res["success"]) {
      final List data = res["data"] ?? [];

      for (Map d in data) {
        walletHistoryDepoWithList.add(WalletHistoryDepoWithModel.fromMap(d));
      }
    }

    this.walletHistoryDepoWithList.assignAll(walletHistoryDepoWithList);

    isLoading.value = false;
  }

  Future<void> amountTransfer() async {
    isLoadingTranfer.value = true;

    final Map res = await NetworkCalls.transfertomainwallet();
    if (res["success"]) {
      CommonMethod.showSuccessToast(msg: res["msg"] ?? "");
      getWalletStaticsApi();
    } else {
      showdialogApiError(res["msg"] ?? "");
    }
    isLoadingTranfer.value = false;
  }

  @override
  void dispose() {
    super.dispose();
    isLoading.close();
    isLoadingTranfer.close();
    walletStatisticsMap.close();
  }
}
