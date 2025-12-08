// ignore_for_file: unrelated_type_equality_checks

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:step_app/logger/app_logger.dart';
import 'package:step_app/networking/common_show_dialogs.dart';
import 'package:step_app/networking/repository/withdraw_wallet_repository.dart';
import 'package:step_app/screens/drawer_menu/wallet/controller/wallet_controller.dart';
import 'package:step_app/screens/enums/wallet_withdrawal_type.dart';
import 'package:step_app/user_controller/user_controller.dart';
import 'package:step_app/utilities/app_notifier.dart';
import 'package:step_app/utilities/app_strings.dart';

import 'migration_info_model.dart';

class MigrateController extends GetxController {
  RxBool isLoading = false.obs;
  RxBool isMigrateLoading = false.obs;
  final UserController userController = Get.find();

  RxBool termCondCheckBox = false.obs;

  TextEditingController amountController = TextEditingController();

  Data data = Data();

  WalletMigrateType? walletTpe;

  @override
  Future<void> onInit() async {
    super.onInit();

    walletTpe =
        (Get.arguments as WalletMigrateType?) ?? WalletMigrateType.stepWallet;

    await migrationInfo();
  }

  Future<void> migrationInfo() async {
    isLoading.value = true;

    try {
      await WithdrawWalletRepository.migrationInfo()
          .then((value) async {
            if (value.success == true && value.data != null) {
              data = value.data ?? Data();
              if (walletTpe == WalletMigrateType.stepWallet) {
                amountController.text = data.stepBalance ?? "0.0";
              } else {
                amountController.text = data.referralBalance ?? "0.0";
              }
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
    if (termCondCheckBox == false) {
      AppNotifier.showErrorSnackBar(
        message: AppStrings.toastPleaseCheckTermsConditions,
      );
      return;
    }
    migrateApi();
  }

  migrateApi() async {
    isMigrateLoading.value = true;

    int walletId = walletTpe == WalletMigrateType.stepWallet
        ? 3
        : 4; // stepMint wallet  = 3 and business wallet  = 4

    final Map<String, dynamic> rawData = {"wallet_id": walletId};

    final Map res = await WithdrawWalletRepository.migrateWallet(rawData);

    if (res["success"]) {
      AppNotifier.showSuccessSnackBar(message: res["msg"] ?? "");

      resetVariable();

      final WalletController walletController = Get.find();
      walletController.refreshPage();
      Navigator.pop(Get.context!);
    } else {
      showdialogApiError(res["msg"]);
    }
    isMigrateLoading.value = false;
  }

  resetVariable() {
    isLoading.value = false;
    amountController.clear();
  }

  @override
  void dispose() {
    super.dispose();
    amountController.dispose();
    isLoading.close();
  }
}
