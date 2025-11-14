// ignore_for_file: unrelated_type_equality_checks

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:step_app/logger/app_logger.dart';
import 'package:step_app/networking/repository/withdraw_wallet_repository.dart';
import 'package:step_app/networking/uitil_function.dart';
import 'package:step_app/screens/drawer_menu/wallet/controller/wallet_controller.dart';
import 'package:step_app/screens/drawer_menu/withdraw/withdrawal_info_model.dart';
import 'package:step_app/screens/enums/wallet_withdrawal_type.dart';
import 'package:step_app/user_controller/user_controller.dart';
import 'package:step_app/utilities/app_notifier.dart';
import 'package:step_app/utilities/app_strings.dart';
import 'package:step_app/utilities/const_funtions.dart';
import '../../../networking/common_show_dialogs.dart';
import 'email_not_verified_dialog.dart';

class WithdrawController extends GetxController {
  RxBool isLoading = false.obs;
  RxBool isWithdrawLoading = false.obs;
  RxnNum receivedAmount = RxnNum(0);
  GlobalKey<FormState> formKey = GlobalKey();
  final UserController userController = Get.find();

  WalletWithdrawalType walletType = WalletWithdrawalType.stepCoinWallet;

  RxBool termCondCheckBox = false.obs;

  Rx<Data> withdrawalInfo = Data().obs;

  RxString balanceAvaliable = ''.obs;

  @override
  Future<void> onInit() async {
    super.onInit();

    walletType =
        (Get.arguments as WalletWithdrawalType?) ??
        WalletWithdrawalType.stepCoinWallet;

    AppLogger.logD("Wallet Type is $walletType");

    withdrawAddressController.text = userController.userData.value.bnbAddress;

    await getWithdrawalInfo();
  }

  Future<void> getWithdrawalInfo() async {
    isLoading.value = true;
    int type = walletType == WalletWithdrawalType.stepCoinWallet
        ? 5
        : walletType == WalletWithdrawalType.referralWallet
        ? 6
        : 7; // 5 for step and 6 for referral   7 for NFT box

    try {
      await WithdrawWalletRepository.withdrawWalletInfo(type)
          .then((value) async {
            if (value.success == true && value.data != null) {
              withdrawalInfo.value = value.data!;

              balanceAvaliable.value =
                  withdrawalInfo.value.walletBalance ?? "0";

              AppLogger.logD('getAvalibleBalance-->${balanceAvaliable.value}');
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

  // --------- WITHDRAW BUTTON CLICK ---------------
  TextEditingController withdrawAddressController = TextEditingController();
  TextEditingController amountcontroller = TextEditingController();

  Future<void> withdrawBtnClick() async {
    if (!formKey.currentState!.validate()) return;

    removeFocusTwo();

    if (termCondCheckBox == false) {
      AppNotifier.showErrorSnackBar(
        message: AppStrings.toastPleaseCheckTermsConditions,
      );
      return;
    }
    if (apiPeramDouble(amountcontroller.text) >
        apiPeramDouble(balanceAvaliable.value)) {
      AppNotifier.showErrorSnackBar(
        message: AppStrings.toastInsufficientFundsInYourWallet,
      );
      return;
    }
    await checkIsEmailVerify();
  }

  Future<void> _performWithdrawApi() async {
    isWithdrawLoading.value = true;

    final Map<String, dynamic> payload = {"mnt_amount": amountcontroller.text};

    final Map response;

    switch (walletType) {
      case WalletWithdrawalType.stepCoinWallet:
        response = await WithdrawWalletRepository.stepCoinWithdrawRequest(
          payload,
        );
        break;
      case WalletWithdrawalType.referralWallet:
        response = await WithdrawWalletRepository.businessCoinWithdrawRequest(
          payload,
        );
        break;
      case WalletWithdrawalType.nftCoinWallet:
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

  // --------------- CHECK IS EMAIL VERIFY API ---------
  Future<void> checkIsEmailVerify() async {
    if (withdrawalInfo.value.isEmailVerify == 0) {
      showdialogEmailNotVerified();
    } else {
      await _performWithdrawApi();
    }
    AppLogger.logD('isEmailVerify-->${withdrawalInfo.value.isEmailVerify}');
  }

  String getWalletName() {
    return walletType == WalletWithdrawalType.stepCoinWallet
       // ? "Step Coin"
        ? "NFT Box"
        : walletType == WalletWithdrawalType.referralWallet
        ? "Business Coin"
        : "Step Legacy";
  }

  resetVariable() {
    isLoading.value = false;

    amountcontroller.clear();
    receivedAmount.value = 0;
    balanceAvaliable.value = "";
  }

  @override
  void dispose() {
    super.dispose();

    withdrawAddressController.dispose();
    amountcontroller.dispose();
    withdrawalInfo.close();
    receivedAmount.close();
    isLoading.close();
  }
}
