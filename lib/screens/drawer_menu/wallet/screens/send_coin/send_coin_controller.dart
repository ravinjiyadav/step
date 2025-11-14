import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:step_app/logger/app_logger.dart';
import 'package:step_app/networking/common_show_dialogs.dart';
import 'package:step_app/networking/repository/withdraw_wallet_repository.dart';
import 'package:step_app/networking/uitil_function.dart';
import 'package:step_app/screens/drawer_menu/wallet/controller/wallet_controller.dart';
import 'package:step_app/screens/drawer_menu/withdraw/withdrawal_info_model.dart';
import 'package:step_app/screens/enums/wallet_withdrawal_type.dart';
import 'package:step_app/user_controller/user_controller.dart';
import 'package:step_app/utilities/app_notifier.dart';
import 'package:step_app/utilities/app_strings.dart';
import 'package:step_app/utilities/const_funtions.dart';

class SendCoinController extends GetxController {
  RxBool isLoading = false.obs;
  RxBool isWithdrawLoading = false.obs;
  RxnNum receivedAmount = RxnNum(0);
  GlobalKey<FormState> formKey = GlobalKey();
  SendType sendType = SendType.legacy;
  RxBool termCondCheckBox = false.obs;
  Rx<Data> withdrawalInfo = Data().obs;
  RxString balanceAvailable = ''.obs;
  TextEditingController withdrawAddressController = TextEditingController();
  TextEditingController amountController = TextEditingController();

  @override
  Future<void> onInit() async {
    super.onInit();
    sendType = (Get.arguments as SendType?) ?? SendType.legacy;
    AppLogger.logD("SendType is $sendType");
    await getWithdrawalInfo();
  }

  Future<void> getWithdrawalInfo() async {
    isLoading.value = true;
    int type = sendType == SendType.legacy
        ? 5
        : sendType == SendType.nftBox
        ? 6
        : 7; // 5 for step and 6 for referral   7 for NFT box

    try {
      await WithdrawWalletRepository.withdrawWalletInfo(type)
          .then((value) async {
            if (value.success == true && value.data != null) {
              withdrawalInfo.value = value.data!;
              balanceAvailable.value =
                  withdrawalInfo.value.walletBalance ?? "0";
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
  maxBtnClick(String value) {
    receivedAmount.value = getPercentRemaingAmount(apiPeramDouble(value), 5);
  }

  Future<void> withdrawBtnClick() async {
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
    await _performWithdrawApi();
  }

  Future<void> _performWithdrawApi() async {
    isWithdrawLoading.value = true;

    final Map<String, dynamic> payload = {"mnt_amount": amountController.text};

    final Map response;

    switch (sendType) {
      case SendType.legacy:
        response = await WithdrawWalletRepository.stepCoinWithdrawRequest(
          payload,
        );
        break;
      case SendType.nftBox:
        response = await WithdrawWalletRepository.businessCoinWithdrawRequest(
          payload,
        );
        break;
      case SendType.business:
        response = await WithdrawWalletRepository.nftCoinWithdrawRequest(
          payload,
        );
        break;
    }

    if (response["success"]) {
      AppNotifier.showSuccessSnackBar(message: response["msg"] ?? "");
      resetVariable();
      await getWithdrawalInfo();

      final WalletController walletController = Get.find();
      walletController.refreshPage();
    } else {
      showdialogApiError(response["msg"]);
    }
    isWithdrawLoading.value = false;
  }

  String getWalletName() {
    return sendType == SendType.legacy
        ? "Legacy Wallet"
        : sendType == SendType.nftBox
        ? "NFT Box Wallet"
        : "Business Wallet";
  }

  resetVariable() {
    isLoading.value = false;

    amountController.clear();
    receivedAmount.value = 0;
    balanceAvailable.value = "";
  }

  @override
  void dispose() {
    super.dispose();
    AppLogger.logD("Controller dispose call");
    withdrawAddressController.dispose();
    amountController.dispose();
    withdrawalInfo.close();
    receivedAmount.close();
    isLoading.close();
  }
}
