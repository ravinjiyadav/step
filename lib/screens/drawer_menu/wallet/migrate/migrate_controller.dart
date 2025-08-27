// ignore_for_file: unrelated_type_equality_checks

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

class MigrateController extends GetxController {
  RxBool isLoading = false.obs;
  RxBool isMigrateLoading = false.obs;
  GlobalKey<FormState> formKey = GlobalKey();
  final UserController userController = Get.find();

  RxBool termCondCheckBox = false.obs;

  TextEditingController amountcontroller = TextEditingController();

  WalletMigrateType? walletTpe;

  @override
  Future<void> onInit() async {
    super.onInit();

    walletTpe =
        (Get.arguments as WalletMigrateType?) ?? WalletMigrateType.stepWallet;

    await getWithdrawalInfo();
  }

  Rx<Data> withdrawalInfo = Data().obs;

  Future<void> getWithdrawalInfo() async {
    isLoading.value = true;

    int type = walletTpe == WalletMigrateType.stepWallet
        ? 3
        : 4; // 3 for step and 4 for referral

    try {
      await WithdrawWalletRepository.withdrawWalletInfo(type)
          .then((value) async {
            if (value.success == true && value.data != null) {
              withdrawalInfo.value = value.data!;

              amountcontroller.text = withdrawalInfo.value.walletBalance ?? "0";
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

  Future<void> migrateBtnClick() async {
    if (!formKey.currentState!.validate()) return;

    removeFocusTwo();

    if (termCondCheckBox == false) {
      AppNotifier.showErrorSnackBar(
        message: AppStrings.toastPleaseCheckTermsConditions,
      );
      return;
    }
    stepWithdrawApi();
  }

  stepWithdrawApi() async {
    isMigrateLoading.value = true;
    final Map<String, dynamic> rawData = {"usd_amount": amountcontroller.text};

    final Map res = await WithdrawWalletRepository.stepWithdrawRequest(rawData);

    if (res["success"]) {
      AppNotifier.showSuccessSnackBar(message: res["msg"] ?? "");

      resetVariable();

      await getWithdrawalInfo();

      final WalletController walletController = Get.find();
      walletController.refreshPage();
    } else {
      showdialogApiError(res["msg"]);
    }
    isMigrateLoading.value = false;
  }

  resetVariable() {
    isLoading.value = false;
    amountcontroller.clear();
  }

  @override
  void dispose() {
    super.dispose();
    amountcontroller.dispose();
    withdrawalInfo.close();
    isLoading.close();
  }
}
