// ignore_for_file: avoid_print

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:step_app/networking/network_calls.dart';
import 'package:step_app/networking/uitil_function.dart';
import 'package:step_app/routes/app_routes.dart';
import 'package:step_app/utilities/common_method.dart';
import 'package:step_app/utilities/const_funtions.dart';

class SignUpController extends GetxController {
  RxBool isLoading = false.obs;

  RxBool userWalletConnect = false.obs;
  RxString walletAddress = "".obs;

  GlobalKey<FormState> signupformKey = GlobalKey();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController cnfPasswordController = TextEditingController();
  TextEditingController referralIdController = TextEditingController();

  Future<void> connectWalletBtnClick() async {
    userWalletConnect.value = true;
  }

  Future<void> signupBtnClick() async {
    // if (userWalletConnect.value == false) {
    //   CommonMethod.showSuccessToast(
    //       msg: "Please Connect Metamask", isSuccess: false);
    //   return;
    // }
    print('run1');
    if (!signupformKey.currentState!.validate()) return;
    print('run1=2');
    await removeFocusTwo();

    isLoading.value = true;

    final Map<String, dynamic> rawData = {
      "bnb_address": walletAddress.value,
      "confirm_password": cnfPasswordController.text.trim(),
      "email": emailController.text.trim(),
      "password": passwordController.text.trim(),
      "termscondition": true
    };

    printDebugCustom('signup raw data==>$rawData');

    final Map res = await NetworkCalls.userRegister(rawData);

    if (res["success"]) {
      CommonMethod.showSuccessToast(msg: res["msg"] ?? "");

      resetVariable();
      Routes.connectWalletScreen();
    } else {
      showdialogApiError(res["msg"]);
    }
    isLoading.value = false;
  }

  resetVariable() {
    isLoading.value = false;
    userWalletConnect.value = false;
    walletAddress.value = "";
    emailController.clear();
    passwordController.clear();
    cnfPasswordController.clear();
    referralIdController.clear();
  }

  @override
  void dispose() {
    super.dispose();
    isLoading.close();
    userWalletConnect.close();
    walletAddress.close();
    emailController.dispose();
    passwordController.dispose();
    cnfPasswordController.dispose();
    referralIdController.dispose();
  }
}
