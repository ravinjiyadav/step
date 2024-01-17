import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:step_app/models/withdraw_model.dart';
import 'package:step_app/networking/network_calls.dart';
import 'package:step_app/networking/uitil_function.dart';
import 'package:step_app/user_controller/user_controller.dart';
import 'package:step_app/utilities/common_method.dart';
import 'package:step_app/utilities/const_funtions.dart';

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

    getWithdrawStaticAndHistoryApi();
  }

  refreshPage() {
    getWithdrawStaticAndHistoryApi();
  }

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

  maxBtnClick(String value) {
    // amountcontroller.text = withdrawStatisticsMap.value.mainBalance;

    recievedAmount.value =
        getPercentRemaingAmount(getDoubleFromString(value), 3);
  }

  TextEditingController withdrawAddressController = TextEditingController();
  TextEditingController amountcontroller = TextEditingController();

  Future<void> withdrawBtnClick() async {
    if (!formKey.currentState!.validate()) return;
    removeFocusTwo();

    if (getDoubleFromString(amountcontroller.text) >
        getDoubleFromString(withdrawStatisticsMap.value.mainBalance)) {
      CommonMethod.showSuccessToast(
          msg: "withdraw amount should be less then available balance",
          isSuccess: false);
      return;
    }

    isWithdrawLoading.value = true;
    final Map<String, dynamic> rawData = {"usd_amount": amountcontroller.text};

    final Map res = await NetworkCalls.addWithdrawRequest(rawData);

    if (res["success"]) {
      CommonMethod.showSuccessToast(msg: res["msg"] ?? "");

      resetVariable();

      refreshPage();
    } else {
      showdialogApiError(res["msg"]);
    }
    isWithdrawLoading.value = false;
  }

  resetVariable() {
    isLoading.value = false;
    // withdrawAddressController.clear();
    amountcontroller.clear();
    recievedAmount.value = 0;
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
