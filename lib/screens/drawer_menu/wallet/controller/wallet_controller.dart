// ignore_for_file: unnecessary_brace_in_string_interps

import 'package:get/get.dart';
import 'package:step_app/logger/app_logger.dart';
import 'package:step_app/models/wallet_statistics_model.dart';
import 'package:step_app/networking/api_end_point.dart';
import 'package:step_app/networking/api_service.dart';
import 'package:step_app/networking/repository/withdraw_wallet_repository.dart';
import 'package:step_app/user_controller/crypto_controller.dart';
import 'package:step_app/user_controller/encrypt_hash.dart';
import 'package:step_app/user_controller/user_controller.dart';
import 'package:step_app/utilities/app_notifier.dart';

import '../../../../networking/common_show_dialogs.dart';

class WalletController extends GetxController {
  RxBool isLoading = false.obs;
  RxInt selectedTabIndex = 1.obs;

  @override
  void onInit() {
    super.onInit();
  }

  refreshPage() async {
    getWalletStaticsApi();
  }

  Rx<WalletStatisticsModel> walletStatisticsMap = WalletStatisticsModel().obs;

  Future<void> getWalletStaticsApi() async {
    isLoading.value = true;

    final Map res = await WithdrawWalletRepository.walletStatistics();

    WalletStatisticsModel walletStatisticsMap = WalletStatisticsModel();

    if (res["success"]) {
      walletStatisticsMap = WalletStatisticsModel.fromMap(res["data"] ?? {});
      AppLogger.logD("walletStatisticsMap $walletStatisticsMap");
    }

    this.walletStatisticsMap.value = walletStatisticsMap;

    isLoading.value = false;
  }

  RxBool isLoadingMeta = false.obs;

  final CryptoController cryptoController = Get.find();

  bool connectInProgress = false;

  bool isCancelled = false;

  Future<void> connectWallet() async {
    cryptoController.connectedWalletAddress = "";

    // Initialize and open the modal to connect wallet
    cryptoController.connectWalletOrDisconnectWallet();

    if (connectInProgress) {
      AppLogger.logD("Connect already in progress, skipping...");
      return;
    }

    connectInProgress = true;

    // Wait for the user to connect wallet
    await Future.doWhile(() async {
      if (isCancelled) {
        AppLogger.logD("Wallet connect loop cancelled");
        return false;
      }
      await Future.delayed(const Duration(milliseconds: 500));
      AppLogger.logD("For loop call");
      return cryptoController.connectedWalletAddress.isEmpty;
    });

    // Wallet connected — get address
    String address = cryptoController.connectedWalletAddress;

    if (address == "") {
      AppLogger.logD("Address Empty ");
      return;
    }

    AppLogger.logD("Update api call $address");

    connectWalletBtnClick(address);
    connectInProgress = false;
  }

  resetVariable() async {
    isCancelled = true;
    connectInProgress = false;
    await Future.delayed(Duration(seconds: 1));
    isCancelled = false;
  }

  Future<void> connectWalletBtnClick(String metamaskAddress) async {
    //  ---- metamask ------

    isLoadingMeta.value = true;
    // final CryptoController cryptoPaymentController = Get.find();
    // String? metamaskAddress =
    //     await cryptoPaymentController.metamaskConnect(isLoadingMeta);
    //
    // if (metamaskAddress == null) {
    //   AppNotifier.showErrorSnackBar(message: AppStrings.toastPleaseReconnect);
    //   isLoadingMeta.value = false;
    //   //  Get.back();
    //   return;
    // }

    String encryptedHash =
        encryptAESCryptoJS(metamaskAddress, ApiEndPoint.encryptHashKey);

    isLoadingMeta.value = true;
    // final Map<String, dynamic> rawData = {"hash": encryptedHash};
    final Map<String, dynamic> rawData = {"bnb_address": metamaskAddress};

    AppLogger.logD("Wallet address is ${metamaskAddress}");
    AppLogger.logD("Wallet address encryptedHash ${encryptedHash}");

    final Map res = await ApiService.addressUpdate(rawData);

    if (res["success"]) {
      AppNotifier.showSuccessSnackBar(message: res["msg"] ?? "");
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
    walletStatisticsMap.close();
  }
}
