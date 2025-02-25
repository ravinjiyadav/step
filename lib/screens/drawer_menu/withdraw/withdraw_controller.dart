import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:step_app/logger/app_logger.dart';
import 'package:step_app/models/withdraw_model.dart';
import 'package:step_app/networking/api_service.dart';
import 'package:step_app/networking/uitil_function.dart';
import 'package:step_app/screens/drawer_menu/wallet/wallet_controller.dart';
import 'package:step_app/screens/drawer_menu/withdraw/withdrawal_time_model.dart';
import 'package:step_app/user_controller/user_controller.dart';
import 'package:step_app/utilities/app_notifier.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/constants.dart';
import '../../../models/dropdown_model.dart';
import '../../../networking/common_show_dialogs.dart';
import 'email_not_verified_dialog.dart';

class WithdrawController extends GetxController {
  RxBool isLoading = false.obs;
  RxBool isWithdrawLoading = false.obs;
  RxnNum recievedAmount = RxnNum(0);
  GlobalKey<FormState> formKey = GlobalKey();
  final UserController userController = Get.find();

  @override
  void onInit() {
    super.onInit();

    withdrawAddressController.text = userController.userData.value.bnbAddress;
    walletTypeController.text = "Stepmint Wallet";

    refreshPage();
  }

  refreshPage() async {
    await getWithdrawStaticAndHistoryApi();

    //  await getDropdownWalletList();
    getAvalibleBalance();

    await getWithdrawalTime();
  }

  // dropdown wallet type
  // RxList<DropdownModel> dropdownWallatTypeList = <DropdownModel>[].obs;
//  Rx<DropdownModel> dropdownWalletTypeSelect = DropdownModel().obs;

  // getDropdownWalletList() {
  //   List walletTypeList =
  //       apiPeramNumber(withdrawStatisticsMap.value.mainBalance) > 0
  //           ? [
  //               {"name": "Main Wallet", "value": "1"},
  //               {"name": "Stepmint Wallet", "value": "2"},
  //             ]
  //           : [
  //               {"name": "Stepmint Wallet", "value": "2"},
  //             ];
  //
  //   AppLogger.logD(
  //       'mainBalance-->${apiPeramNumber(withdrawStatisticsMap.value.mainBalance)} , type list--->$walletTypeList');
  //
  //   List<DropdownModel> dropdownWallatTypeList = <DropdownModel>[];
  //   for (Map wallet in walletTypeList) {
  //     dropdownWallatTypeList.add(
  //         DropdownModel.fromMap(wallet["name"] ?? "", wallet["value"] ?? ""));
  //   }
  //   // this.dropdownWallatTypeList.assignAll(dropdownWallatTypeList);
  //   //
  //   // dropdownWalletTypeSelect.value = this.dropdownWallatTypeList.first;
  // }

// --------------------- history get---------
  Rx<WithdrawStaticsModel> withdrawStatisticsMap = WithdrawStaticsModel().obs;
  RxList<WithdrawHistoryModel> withdrawHistoryList =
      <WithdrawHistoryModel>[].obs;

  Future<void> getWithdrawStaticAndHistoryApi() async {
    isLoading.value = true;

    final Map res = await ApiService.withdrawalhistory();

    WithdrawStaticsModel withdrawStatisticsMap = WithdrawStaticsModel();
    List<WithdrawHistoryModel> withdrawHistoryList = [];

    if (res["success"]) {
      withdrawStatisticsMap =
          WithdrawStaticsModel.fromMap(res["data"]["statistics"][0] ?? {});
      final List data = res["data"]["History"] ?? [];

      for (Map d in data) {
        withdrawHistoryList.add(WithdrawHistoryModel.fromMap(d));
      }
    }

    this.withdrawStatisticsMap.value = withdrawStatisticsMap;
    this.withdrawHistoryList.assignAll(withdrawHistoryList);

    isLoading.value = false;
  }

// -------------------------------------------------------
//   dropdownToggel() {
//     resetVariable();
//     getAvalibleBalance();
//   }

  RxString balanceAvaliable = ''.obs;

  String getAvalibleBalance() {
    // if (dropdownWalletTypeSelect.value.value == '1') {
    //   balanceAvaliable.value = withdrawStatisticsMap.value.mainBalance;
    // } else {
    //   balanceAvaliable.value = withdrawStatisticsMap.value.stepBalance;
    // }

    balanceAvaliable.value = withdrawStatisticsMap.value.stepBalance;

    AppLogger.logD('getAvalibleBalance-->${balanceAvaliable.value}');

    return balanceAvaliable.value;
  }

// --------- MAX BUTTON CLICK ---------------
  maxBtnClick(String value) {
    // recievedAmount.value = getPercentRemaingAmount(apiPeramDouble(value), 3);
    recievedAmount.value = getPercentRemaingAmount(apiPeramDouble(value), 5);
  }

// --------- WITHDRAW BUTTON CLICK ---------------
  TextEditingController withdrawAddressController = TextEditingController();
  TextEditingController amountcontroller = TextEditingController();
  TextEditingController walletTypeController = TextEditingController();

  Future<void> withdrawBtnClick() async {
    if (!formKey.currentState!.validate()) return;

    removeFocusTwo();

    if (apiPeramDouble(amountcontroller.text) >
        apiPeramDouble(balanceAvaliable.value)) {
      // CommonMethod.showSuccessToast(
      //     msg: "Insufficient funds in your Wallet", isSuccess: false);
      AppNotifier.showErrorSnackBar(
          message: "Insufficient funds in your Wallet");
      return;
    }

    // ---- check is verify email -----------
    await checkIsEmailVerify();
  }

  withdrawApi() async {
    isWithdrawLoading.value = true;
    final Map<String, dynamic> rawData = {
      "usd_amount": amountcontroller.text,
      "unhold": true
    };

    final Map res = await ApiService.addWithdrawRequest(rawData);

    if (res["success"]) {
      // CommonMethod.showSuccessToast(msg: res["msg"] ?? "");
      AppNotifier.showSuccessSnackBar(message: res["msg"] ?? "");

      resetVariable();

      refreshPage();

      final WalletController walletController = Get.find();
      walletController.refreshPage();
    } else {
      showdialogApiError(res["msg"]);
    }
    isWithdrawLoading.value = false;
  }

  // --------------- CHECK IS EMAIL VERIFY API ---------
  Future<void> checkIsEmailVerify() async {
    isWithdrawLoading.value = true;
    final Map<String, dynamic> rawData = {};
    final Map res = await ApiService.getEmailVerifyStatus(rawData);
    isWithdrawLoading.value = false;
    if (res["success"]) {
      Map data = res["data"] ?? {};
      int isEmailVerify = data["is_email_verify"] ?? 0;

      if (isEmailVerify == 0) {
        showdialogEmailNotVerified();
      }
      // else if (phoneVerify == false) {
      //   showDialogPhoneNotVerified();
      // }
      else {
        withdrawApi();
      }
      AppLogger.logD('isEmailVerify-->$isEmailVerify');
    }
  }

  RxBool isLoadingTimer = false.obs;

  // WithdrawTimeData data = WithdrawTimeData();
  //
  // Future<void> getNotificationList() async {
  //   try {
  //     final value = await ApiService.getWithdrawalTime();
  //     if (value.success) {
  //       if (value.data != null) {
  //         data = value.data!;
  //       }
  //     } else {
  //       AppLogger.logD(value.msg ?? "");
  //     }
  //   } catch (e) {
  //     AppLogger.logD("Error: $e");
  //   } finally {
  //     isLoadingTimer.value = false;
  //   }
  // }
  //

  WithdrawTimeData withdrawTimeData = WithdrawTimeData();

  Future<void> getWithdrawalTime() async {
    isLoadingTimer.value = true;
    try {
      await ApiService.getWithdrawalTime().then((value) async {
        if (value.success == true && value.data != null) {
          withdrawTimeData = value.data!;
        }
      }).onError((error, stackTrace) async {
        AppLogger.logD(error.toString());
      });
    } catch (e) {
      AppLogger.logD("Error: $e");
    } finally {
      isLoadingTimer.value = false;
    }
  }

  resetVariable() {
    isLoading.value = false;

    amountcontroller.clear();
    recievedAmount.value = 0;
    balanceAvaliable.value = "";
  }

  @override
  void dispose() {
    super.dispose();

    withdrawAddressController.dispose();
    amountcontroller.dispose();
    withdrawStatisticsMap.close();
    withdrawHistoryList.close();
    recievedAmount.close();
    isLoading.close();
  }
}
