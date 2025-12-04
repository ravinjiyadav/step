import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:step_app/logger/app_logger.dart';
import 'package:step_app/networking/common_show_dialogs.dart';
import 'package:step_app/networking/repository/withdraw_wallet_repository.dart';
import 'package:step_app/networking/uitil_function.dart';
import 'package:step_app/routes/app_routes.dart';
import 'package:step_app/screens/drawer_menu/wallet/controller/wallet_controller.dart';
import 'package:step_app/screens/drawer_menu/wallet/screens/send_coin/send_coin_info_model.dart';
import 'package:step_app/screens/enums/wallet_withdrawal_type.dart';
import 'package:step_app/utilities/app_notifier.dart';
import 'package:step_app/utilities/app_strings.dart';
import 'package:step_app/utilities/const_funtions.dart';

class SendCoinController extends GetxController {
  RxBool isLoading = false.obs;
  RxBool isTransferLoading = false.obs;
  GlobalKey<FormState> formKey = GlobalKey();
  SendType sendType = SendType.legacy;
  RxBool termCondCheckBox = false.obs;
  Rx<SendCoinData> walletInfo = SendCoinData().obs;
  RxString balanceAvailable = ''.obs;
  TextEditingController addressController = TextEditingController();
  TextEditingController amountController = TextEditingController();

  RxnNum receivedAmount = RxnNum(0);

  String email = "";

  @override
  Future<void> onInit() async {
    super.onInit();
    sendType = (Get.arguments as SendType?) ?? SendType.legacy;
    AppLogger.logD("SendType is $sendType");
    await getTransferCreditInfo();
  }

  Future<void> getTransferCreditInfo() async {
    isLoading.value = true;
    int type = sendType == SendType.nftBox
        ? 5
        : sendType == SendType.business
        ? 6
        : 7;

    try {
      await WithdrawWalletRepository.transferCreditInfo(type)
          .then((value) async {
            if (value.success == true && value.data != null) {
              walletInfo.value = value.data!;
              balanceAvailable.value = walletInfo.value.walletBalance ?? "0";
              AppLogger.logD(
                'Get Available Balance-->${balanceAvailable.value}',
              );
            } else {
              AppLogger.logD(value.msg ?? "");
            }
            isLoading.value = false;
          })
          .onError((error, stackTrace) async {
            AppLogger.logD(error.toString());
            isLoading.value = false;
          });
    } catch (e) {
      AppLogger.logD("Error: $e");
    } finally {
      isLoading.value = false;
    }
  }

  // --------- MAX BUTTON CLICK ---------------

  Future<void> sendBtnClick() async {
    if (!formKey.currentState!.validate()) return;
    removeFocusTwo();
    if (termCondCheckBox == false) {
      AppNotifier.showErrorSnackBar(
        message: AppStrings.toastPleaseCheckTermsConditions,
      );
      return;
    }
    if (apiPeramDouble(amountController.text) >
        apiPeramDouble(balanceAvailable.value)) {
      AppNotifier.showErrorSnackBar(
        message: AppStrings.toastInsufficientFundsInYourWallet,
      );
      return;
    }
    //  await _transferApi();
    await _sendOtpApi();
  }

  void navigateToVerifyOtpScreen() {
    Routes.creditOtpVerifyScreen(SendType.business).then((value) async {
      if (value == true) {
        AppLogger.logD("Refresh screen");

        resetVariable();
        await getTransferCreditInfo();
        final WalletController walletController = Get.find();
        walletController.refreshPage();
      } else {
        AppLogger.logD("Not Refresh screen");
      }
    });
  }

  // Future<void> _transferApi() async {
  //   isTransferLoading.value = true;
  //   int type = sendType == SendType.nftBox
  //       ? 5
  //       : sendType == SendType.business
  //       ? 6
  //       : 7;
  //
  //   final Map<String, dynamic> payload = {
  //     "transfer_amount": amountController.text,
  //     "receiver_address": addressController.text.trim(),
  //     "walletType": type,
  //   };
  //
  //   final Map response = await WithdrawWalletRepository.transferRequest(
  //     payload,
  //   );
  //
  //   if (response["success"]) {
  //     AppNotifier.showSuccessSnackBar(message: response["msg"] ?? "");
  //     resetVariable();
  //     await getTransferCreditInfo();
  //
  //     final WalletController walletController = Get.find();
  //     walletController.refreshPage();
  //   } else {
  //     showdialogApiError(response["msg"]);
  //   }
  //   isTransferLoading.value = false;
  // }

  Future<void> _sendOtpApi() async {
    isTransferLoading.value = true;
    final Map<String, dynamic> payload = {
      "receiver_address": addressController.text.trim(),
    };

    final Map response =
        await WithdrawWalletRepository.sendCreditTransferEmailOtp(payload);

    if (response["success"]) {
      email = response["data"]["email"] ?? "";
      navigateToVerifyOtpScreen();
      AppNotifier.showSuccessSnackBar(message: response["msg"] ?? "");
      //  resetVariable();
      //  await getTransferCreditInfo();
      // final WalletController walletController = Get.find();
      // walletController.refreshPage();
    } else {
      showdialogApiError(response["msg"]);
    }
    isTransferLoading.value = false;
  }

  resetVariable() {
    isLoading.value = false;
    amountController.clear();
    receivedAmount.value = 0;
    balanceAvailable.value = "";
  }

  String getWalletName() {
    return sendType == SendType.legacy
        ? "Step Legacy Wallet"
        : sendType == SendType.nftBox
        ? "NFT Box Wallet"
        : "Business Coin Wallet";
  }

  // --------- MAX BUTTON CLICK ---------------
  calculateReceived(String value) {
    receivedAmount.value = getPercentRemaingAmount(apiPeramDouble(value), 5);
  }

  @override
  void dispose() {
    super.dispose();
    AppLogger.logD("Controller dispose call");
    addressController.dispose();
    amountController.dispose();
    walletInfo.close();
    isLoading.close();
  }
}
