import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:step_app/logger/app_logger.dart';
import 'package:step_app/models/withdraw_model.dart';
import 'package:step_app/networking/network_calls.dart';
import 'package:step_app/networking/uitil_function.dart';
import 'package:step_app/routes/app_routes.dart';
import 'package:step_app/screens/drawer_menu/wallet/wallet_controller.dart';
import 'package:step_app/user_controller/user_controller.dart';
import 'package:step_app/utilities/common_method.dart';
import 'package:step_app/utilities/const_funtions.dart';
import '../../../models/dropdown_model.dart';
import '../../../networking/common_show_dialogs.dart';
import '../email_verification/email_not_verified_dialog.dart';

class WithdrawController extends GetxController {
  RxBool isLoading = false.obs;
  RxBool isWithdrawLoading = false.obs;
  RxnNum recievedAmount = RxnNum(0);
  GlobalKey<FormState> formKey = GlobalKey();
  final UserController userController = Get.find();

  @override
  void onInit() {
    super.onInit();

    AppLogger.logD(
        "wallet address is ${userController.userData.value.bnbAddress}");

    withdrawAddressController.text = userController.userData.value.bnbAddress;
    walletTypeController.text = "Stepmint Wallet";

    refreshPage();
  }

  refreshPage() async {
    await getWithdrawStaticAndHistoryApi();

    await getDropdownWalletList();
    getAvalibleBalance();
  }

  // dropdown wallet type
  RxList<DropdownModel> dropdownWallatTypeList = <DropdownModel>[].obs;
  Rx<DropdownModel> dropdownWalletTypeSelect = DropdownModel().obs;

  getDropdownWalletList() {
    List walletTypeList =
        apiPeramNumber(withdrawStatisticsMap.value.mainBalance) > 0
            ? [
                {"name": "Main Wallet", "value": "1"},
                {"name": "Stepmint Wallet", "value": "2"},
              ]
            : [
                {"name": "Stepmint Wallet", "value": "2"},
              ];

    printDebugCustom(
        'mainBalance-->${apiPeramNumber(withdrawStatisticsMap.value.mainBalance)} , type list--->$walletTypeList');

    List<DropdownModel> dropdownWallatTypeList = <DropdownModel>[];
    for (Map wallet in walletTypeList) {
      dropdownWallatTypeList.add(
          DropdownModel.fromMap(wallet["name"] ?? "", wallet["value"] ?? ""));
    }
    this.dropdownWallatTypeList.assignAll(dropdownWallatTypeList);

    dropdownWalletTypeSelect.value = this.dropdownWallatTypeList.first;
  }

// --------------------- history get---------
  Rx<WithdrawStaticsModel> withdrawStatisticsMap = WithdrawStaticsModel().obs;
  RxList<WithdrawHistoryModel> withdrawHistoryList =
      <WithdrawHistoryModel>[].obs;

  Future<void> getWithdrawStaticAndHistoryApi() async {
    isLoading.value = true;

    final Map res = await NetworkCalls.withdrawalhistory();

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
  dropdownToggel() {
    resetVariable();
    getAvalibleBalance();
  }

  RxString balanceAvaliable = ''.obs;

  String getAvalibleBalance() {
    if (dropdownWalletTypeSelect.value.value == '1') {
      balanceAvaliable.value = withdrawStatisticsMap.value.mainBalance;
    } else {
      balanceAvaliable.value = withdrawStatisticsMap.value.stepBalance;
    }
    printDebugCustom('getAvalibleBalance-->${balanceAvaliable.value}');
    return balanceAvaliable.value;
  }

// --------- MAX BUTTON CLICK ---------------
  maxBtnClick(String value) {
    recievedAmount.value = getPercentRemaingAmount(apiPeramDouble(value), 3);
  }

// --------- WITHDRAW BUTTON CLICK ---------------
  TextEditingController withdrawAddressController = TextEditingController();
  TextEditingController amountcontroller = TextEditingController();
  TextEditingController walletTypeController = TextEditingController();

  Future<void> withdrawBtnClick() async {
    if (!formKey.currentState!.validate()) return;

    // if (dropdownWalletTypeSelect.value.value == '') {
    //   CommonMethod.showSuccessToast(
    //       msg: "Please Select Wallet", isSuccess: false);
    //   return;
    // }
    //dropdown remove

    removeFocusTwo();

    if (apiPeramDouble(amountcontroller.text) >
        apiPeramDouble(balanceAvaliable.value)) {
      CommonMethod.showSuccessToast(
          msg: "Insufficient funds in your Wallet", isSuccess: false);
      return;
    }

    // ---- check is verify email -----------
    bool checkIsEmailVerifed = await checkIsEmailVerify();
    printDebugCustom('checkIsEmailVerifed-->$checkIsEmailVerifed');
    if (checkIsEmailVerifed == false) {
      bool emailVerifyProcessStartNow = await showdialogEmailNotVerified();

      // if (emailVerifyProcessStartNow == true) {
      //   Routes.emailEnterForVerifyScreen();
      // }
      return;
    }
    // ------------------------------------------

    isWithdrawLoading.value = true;
    final Map<String, dynamic> rawData = {
      "usd_amount": amountcontroller.text,
      "unhold": true
    };

    // final Map res = dropdownWalletTypeSelect.value.value == '1'
    //     ? await NetworkCalls.addmainwalletwithdrawrequest(rawData)
    //     : await NetworkCalls.addWithdrawRequest(rawData);

    final Map res = await NetworkCalls.addWithdrawRequest(rawData);

    if (res["success"]) {
      CommonMethod.showSuccessToast(msg: res["msg"] ?? "");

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
  Future<bool> checkIsEmailVerify() async {
    isWithdrawLoading.value = true;
    final Map<String, dynamic> rawData = {};
    final Map res = await NetworkCalls.getEmailVerifyStatus(rawData);
    isWithdrawLoading.value = false;
    if (res["success"]) {
      Map data = res["data"] ?? {};
      int isEmailVerify = data["is_email_verify"] ?? 0;
      printDebugCustom('isEmailVerify-->$isEmailVerify');
      return isEmailVerify == 1 ? true : false;
    }
    return false;
    // return false;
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
