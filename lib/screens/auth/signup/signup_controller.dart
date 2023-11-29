// ignore_for_file: avoid_print

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:step_app/networking/network_calls.dart';
import 'package:step_app/networking/uitil_function.dart';
import 'package:step_app/routes/app_routes.dart';
import 'package:step_app/user_controller/crypto_controller.dart';
import 'package:step_app/user_controller/encrypt_hash.dart';
import 'package:step_app/utilities/common_method.dart';
import 'package:step_app/utilities/const_funtions.dart';

class SignUpController extends GetxController {
  RxBool isLoading = false.obs;

  RxString encryptedHash = "".obs;

  GlobalKey<FormState> signupformKey = GlobalKey();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController cnfPasswordController = TextEditingController();
  TextEditingController referralIdController = TextEditingController();

  Future<void> connectWalletBtnClick() async {
    isLoading.value = true;
    final CryptoController cryptoPaymentController = Get.find();

    String? metamaskAddress =
        await cryptoPaymentController.metamaskConnect(isLoading);

    if (metamaskAddress == null) {
      CommonMethod.showSuccessToast(msg: "Please Re-connect");
      isLoading.value = false;
      return;
    }

    encryptedHash.value =
        encryptAESCryptoJS(metamaskAddress, "ASZFGKJKLASDHGHJ");
    isLoading.value = false;
  }

  Future<void> signupBtnClick() async {
    if (encryptedHash.value == "") {
      CommonMethod.showSuccessToast(
          msg: "Please Connect Metamask", isSuccess: false);
      return;
    }

    if (!signupformKey.currentState!.validate()) return;

    await removeFocusTwo();

    isLoading.value = true;

    final Map<String, dynamic> rawData = {
      // "bnb_address": encryptedHash.value,
      "hash": encryptedHash.value,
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

    encryptedHash.value = "";
    emailController.clear();
    passwordController.clear();
    cnfPasswordController.clear();
    referralIdController.clear();
  }

  @override
  void dispose() {
    super.dispose();
    isLoading.close();

    encryptedHash.close();
    emailController.dispose();
    passwordController.dispose();
    cnfPasswordController.dispose();
    referralIdController.dispose();
  }
}
