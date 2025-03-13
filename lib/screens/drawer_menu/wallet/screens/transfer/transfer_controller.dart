import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:step_app/logger/app_logger.dart';
import 'package:step_app/networking/common_show_dialogs.dart';
import 'package:step_app/networking/repository/withdraw_wallet_repository.dart';
import 'package:step_app/networking/uitil_function.dart';
import 'package:step_app/screens/drawer_menu/wallet/controller/wallet_controller.dart';
import 'package:step_app/screens/drawer_menu/wallet/screens/transfer/model/business_wallet_detail_model.dart';
import 'package:step_app/utilities/app_notifier.dart';
import 'package:step_app/utilities/app_strings.dart';
import 'package:step_app/utilities/const_funtions.dart';

import 'model/business_wallet_transfer_history_model.dart';

class TransferController extends GetxController {
  GlobalKey<FormState> formKey = GlobalKey();
  TextEditingController amountController = TextEditingController();
  RxBool termCondCheckBox = false.obs;

  RxBool isLoading = false.obs;

  Rx<BusinessDetails> businessWalletDetail = BusinessDetails().obs;

  @override
  void onInit() {
    super.onInit();
    getBusinessDetails();
  }

  Future<void> getBusinessDetails() async {
    isLoading.value = true;

    try {
      await WithdrawWalletRepository.businessWalletDetails()
          .then((value) async {
        if (value.success == true && value.data != null) {
          businessWalletDetail.value = value.data!;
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

  RxBool isTransferBtnLoading = false.obs;

  Future<void> transferAmount() async {
    if (apiPeramDouble(amountController.text) >
        apiPeramDouble(businessWalletDetail.value.businessWalletBalance)) {
      AppNotifier.showErrorSnackBar(
          message: AppStrings.toastInsufficientFundsInYourWallet);
      return;
    }

    removeFocusTwo();
    isTransferBtnLoading.value = true;

    Map req = {"amount": amountController.text};
    await WithdrawWalletRepository.transferAmount(req).then((res) async {
      if (res["success"] == true) {
        AppNotifier.showSuccessSnackBar(message: res["msg"] ?? "");

        resetScreen();
      } else {
        showdialogApiError(res["msg"]);

        AppLogger.logD(res["msg"] ?? "");
      }
      isTransferBtnLoading.value = false;
    }).onError((error, stackTrace) async {
      AppNotifier.showErrorSnackBar(message: error.toString());

      AppLogger.logD(error.toString());
      isTransferBtnLoading.value = false;
    });
  }

  onMaxClick() {
    amountController.text =
        apiPeramInt(businessWalletDetail.value.businessWalletBalance ?? "")
            .toString();
  }

  resetScreen() {
    amountController.clear();
    businessWalletDetail = BusinessDetails().obs;
    final WalletController walletController = Get.find();
    getBusinessDetails();
    walletController.refreshPage();
  }
}
