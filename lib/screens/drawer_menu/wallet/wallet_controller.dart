// ignore_for_file: unnecessary_brace_in_string_interps

import 'package:get/get.dart';
import 'package:step_app/logger/app_logger.dart';
import 'package:step_app/models/wallet_deposit_withdraw_history_model.dart';
import 'package:step_app/models/wallet_statistics_model.dart';
import 'package:step_app/networking/api_end_point.dart';
import 'package:step_app/networking/api_service.dart';
import 'package:step_app/user_controller/crypto_controller.dart';
import 'package:step_app/user_controller/encrypt_hash.dart';
import 'package:step_app/user_controller/user_controller.dart';
import 'package:step_app/utilities/app_notifier.dart';
import 'package:step_app/utilities/app_strings.dart';
import '../../../networking/common_show_dialogs.dart';

class WalletController extends GetxController {
  String text = "0x54fee345d9d0c10b946101f758e6e3c6c4a";

  RxBool isLoading = false.obs;
  RxBool isLoadingTranfer = false.obs;
  RxInt selectedTabIndex = 1.obs;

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

    final Map res = await ApiService.walletStatistics();

    WalletStatisticsModel walletStatisticsMap = WalletStatisticsModel();

    if (res["success"]) {
      walletStatisticsMap = WalletStatisticsModel.fromMap(res["data"] ?? {});
      AppLogger.logD("walletStatisticsMap $walletStatisticsMap");
    }

   // InAppReviewHandler.showInAppReview();
    this.walletStatisticsMap.value = walletStatisticsMap;

    isLoading.value = false;
  }

  RxList<WalletHistoryDepoWithModel> walletHistoryDepoWithList =
      <WalletHistoryDepoWithModel>[].obs;

  Future<void> getWalletHistoryListApi() async {
    isLoading.value = true;

    final Map res = await ApiService.depositwithdrwalhistory();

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

    final Map res = await ApiService.transfertomainwallet();
    if (res["success"]) {
      // CommonMethod.showSuccessToast(msg: res["msg"] ?? "");
      AppNotifier.showSuccessSnackBar(message:res["msg"] ?? "" );
      getWalletStaticsApi();
    } else {
      showdialogApiError(res["msg"] ?? "");
    }
    isLoadingTranfer.value = false;
  }

  RxBool isLoadingMeta = false.obs;

  Future<void> connectWalletBtnClick() async {
    //  ---- metamask ------

    isLoadingMeta.value = true;
    final CryptoController cryptoPaymentController = Get.find();
    String? metamaskAddress =
        await cryptoPaymentController.metamaskConnect(isLoadingMeta);

    if (metamaskAddress == null) {
      // CommonMethod.showSuccessToast(msg: "Please Re-connect", isSuccess: false);
AppNotifier.showErrorSnackBar(message:AppStrings.toastPleaseReconnect);
      isLoadingMeta.value = false;
      //  Get.back();
      return;
    }

    String encryptedHash =
        encryptAESCryptoJS(metamaskAddress, ApiEndPoint.encryptHashKey);

    isLoadingMeta.value = true;
    // final Map<String, dynamic> rawData = {"hash": encryptedHash};
    final Map<String, dynamic> rawData = {"bnb_address": metamaskAddress};

    AppLogger.logD("Wallet address is ${metamaskAddress}");
    AppLogger.logD("Wallet address encryptedHash ${encryptedHash}");

    final Map res = await ApiService.addressUpdate(rawData);

    if (res["success"]) {
      // CommonMethod.showSuccessToast(msg: res["msg"] ?? "");
      AppNotifier.showSuccessSnackBar(message:res["msg"] ?? "" );
      final UserController userController = Get.find();
      await userController.setOnConnectWallet(metamaskAddress);
    } else {
      // user not register

      showdialogApiError(res["msg"] ?? "");
    }

    AppLogger.logD("Step last");
    isLoadingMeta.value = false;
  }

  @override
  void dispose() {
    super.dispose();
    isLoading.close();
    isLoadingTranfer.close();
    walletStatisticsMap.close();
  }
}
