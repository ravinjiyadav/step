import 'package:get/get.dart';
import 'package:step_app/logger/app_logger.dart';
import 'package:step_app/networking/api_end_point.dart';
import 'package:step_app/networking/api_service.dart';
import 'package:step_app/networking/common_show_dialogs.dart';
import 'package:step_app/networking/repository/nft_box_repository.dart';
import 'package:step_app/user_controller/crypto_controller.dart';
import 'package:step_app/user_controller/encrypt_hash.dart';
import 'package:step_app/user_controller/user_controller.dart';
import 'package:step_app/utilities/app_notifier.dart';
import 'package:step_app/utilities/app_strings.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/enum.dart';

import 'nft_box_detail_model.dart';

class NftBoxDetailController extends GetxController {
  RxBool unSelectCard = false.obs;

  int amount = 0;

  RxBool termCondCheckBox = false.obs;
  RxBool isLoading = false.obs;

  Rx<NftDetailsData> nftDetails = NftDetailsData().obs;

  RxBool isLoadingMeta = false.obs;
  RxBool isLoading1 = false.obs;

  @override
  void onInit() {
    super.onInit();

    if (Get.arguments != null && Get.arguments?["amount"] != null) {
      amount = Get.arguments?["amount"];
    }

    AppLogger.logD("Amount is $amount");

    getNftBoxDetails();
  }

  Future<void> getNftBoxDetails() async {
    isLoading.value = true;

    try {
      await NftBoxRepository.getNFtBoxPurchasingDetails(amount.toString())
          .then((value) async {
        if (value.success == true && value.data != null) {
          nftDetails.value = value.data!;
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
      return;
    }
    AppLogger.logD("Address to login: $address");

    AppLogger.logD("Update api call");

    connectWalletBtnClick(address);

    connectInProgress = false;
  }

  Future<void> connectWalletBtnClick(String metamaskAddress) async {
    //  ---- metamask ------

    isLoadingMeta.value = true;
    // final CryptoController cryptoPaymentController = Get.find();
    // String? metamaskAddress =
    //     await cryptoPaymentController.metamaskConnect(isLoadingMeta);
    //
    // if (metamaskAddress == null) {
    //   // CommonMethod.showSuccessToast(msg: "Please Re-connect", isSuccess: false);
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

    AppLogger.logD("Wallet address is $metamaskAddress");
    AppLogger.logD("Wallet address encryptedHash $encryptedHash");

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
  void onClose() {
    isCancelled = true;
    AppLogger.logD("on close call");
    super.onClose();
  }

  Future<void> buyBtnClick() async {
    bool value = await checkTerCondition();

    if (value) {
      return;
    }
    bool result2 = await showdialogDeleteAccount2("confirmation",
        "Confirming the purchase of this plan?", DialogType.buyNowConfirm);
    if (result2 == false) return;

// ----- link ------
    isLoading1.value = true;
    final UserController userController = Get.find();

    String buyRowPerm =
        '{"id":${userController.userData.value.userId},"email":"${userController.userData.value.email}","bnb_address":"${userController.userData.value.bnbAddress}","authToken":"${userController.userData.value.jwtToken}"}&nftBoxValue=$amount';

    String base64Encoded = base64StringEncode(buyRowPerm);
    String buyUrl = '${ApiEndPoint.buyNowNftBoxBaseUrlMetamask}$base64Encoded';
    AppLogger.logD("Url is   $buyUrl");
    launchUrlMetamask(buyUrl);
    isLoading1.value = false;
  }

  Future<bool> checkTerCondition() async {
    if (termCondCheckBox.value == false) {
      AppNotifier.showErrorSnackBar(
          message:
              AppStrings.toastPleaseCheckTermsConditionsBeforeMovingFurther);
      return true;
    }
    return false;
  }
}
