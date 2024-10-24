// ignore_for_file: avoid_print
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:step_app/models/deposit_model.dart';
import 'package:step_app/networking/dio_api.dart';
import 'package:step_app/networking/network_calls.dart';
import 'package:step_app/user_controller/user_controller.dart';
import 'package:step_app/utilities/const_funtions.dart';

class DepositController extends GetxController {
  RxBool isLoading = false.obs;
  RxBool isLoading1 = false.obs;
  GlobalKey<FormState> formKey = GlobalKey();

  @override
  void onInit() {
    super.onInit();

    getDipositHistoryApi();
  }

  refreshPage() {
    getDipositHistoryApi();
    resetVariable();
  }

  RxList<DepositHistoryModel> dipositHistoryList = <DepositHistoryModel>[].obs;
  Future<void> getDipositHistoryApi() async {
    isLoading.value = true;

    final Map res = await NetworkCalls.mntdeposithistory();

    List<DepositHistoryModel> dipositHistoryList = [];

    if (res["success"]) {
      final List data = res["data"] ?? [];
      for (Map d in data) {
        dipositHistoryList.add(DepositHistoryModel.fromMap(d));
      }
    }

    this.dipositHistoryList.assignAll(dipositHistoryList);

    isLoading.value = false;
  }

  TextEditingController amountcontroller = TextEditingController();
  TextEditingController connectedAddressController = TextEditingController();
  TextEditingController ownerAddressController = TextEditingController();

  // Future<void> depositBtnClick() async {
  //   isLoading1.value = true;
  //   final UserController userController = Get.find();
  //   if (userController.userData.value.jwtToken == "") {}
  //   // ----------------------
  //
  //   // bool isMetamaskLogin = await userController.isMetamaskLoginGet();
  //   String depositRowPerm =
  //       '{"id":${userController.userData.value.userId},"email":"${userController.userData.value.email}","bnb_address":"${userController.userData.value.bnbAddress}","authToken":"${userController.userData.value.jwtToken}"}';
  //
  //   String base64Encoded = base64StringEncode(depositRowPerm);
  //   // String depositUrl =
  //   //     '${isMetamaskLogin ? DioAPI.depositeBaseUrlMetamask : DioAPI.depositeBaseUrlTrustWallet}$base64Encoded';
  //   String depositUrl = '${DioAPI.depositeBaseUrlMetamask}$base64Encoded';
  //   // printDebugCustom('depositUrl-->$depositUrl');
  //
  //   launchUrlMetamask(depositUrl);
  //   isLoading1.value = false;
  //
  //   // ----------------
  //   // String depositUrl =
  //   //     '${DioAPI.depositeBaseUrl}{"id":${userController.userData.value.userId},"email":"${userController.userData.value.email}","bnb_address":"${userController.userData.value.bnbAddress}","authtoken":"${userController.userData.value.jwtToken}"}';
  //
  //   // await launchUrlMetamask(depositUrl);
  //   // isLoading1.value = false;
  // }

  resetVariable() {
    isLoading.value = false;
    isLoading1.value = false;
    amountcontroller.clear();
    connectedAddressController.clear();
    ownerAddressController.clear();
  }

  @override
  void dispose() {
    super.dispose();
    isLoading.close();
    amountcontroller.dispose();
    connectedAddressController.dispose();
    ownerAddressController.dispose();
    dipositHistoryList.close();
  }
}
