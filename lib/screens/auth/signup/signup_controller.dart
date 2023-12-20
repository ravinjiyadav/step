// ignore_for_file: avoid_print
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:step_app/networking/network_calls.dart';
import 'package:step_app/networking/uitil_function.dart';
import 'package:step_app/routes/app_routes.dart';
import 'package:step_app/utilities/common_method.dart';
import 'package:step_app/utilities/const_funtions.dart';

class SignUpController extends GetxController {
  RxString walletAddress = "".obs;
  @override
  void onInit() {
    super.onInit();
    walletAddress.value = Get.arguments["walletAddress"] ?? "";
    print('walletAddress--->${walletAddress.value}');

    if (walletAddress.value == "") {
      Get.back();
      return;
    }

    connectedWalletController.text = walletAddress.value;
  }

  RxBool isLoading = false.obs;
  // RxString walletAddress = "".obs;

  GlobalKey<FormState> signupformKey = GlobalKey();
  TextEditingController emailController = TextEditingController();
  TextEditingController connectedWalletController = TextEditingController();
  // TextEditingController passwordController = TextEditingController();
  // TextEditingController cnfPasswordController = TextEditingController();
  TextEditingController referralIdController = TextEditingController();

  // Future<void> connectWalletBtnClick() async {
  //   isLoading.value = true;
  //   final CryptoController cryptoPaymentController = Get.find();

  //   String? metamaskAddress =
  //       await cryptoPaymentController.metamaskConnect(isLoading);

  //   if (metamaskAddress == null) {
  //     CommonMethod.showSuccessToast(msg: "Please Re-connect", isSuccess: false);
  //     isLoading.value = false;
  //     return;
  //   }

  //   walletAddress.value = metamaskAddress;
  //   isLoading.value = false;
  // }

  Future<void> signupBtnClick() async {
    // if (walletAddress.value == "") {
    //   CommonMethod.showSuccessToast(
    //       msg: "Please Connect Metamask", isSuccess: false);
    //   await connectWalletBtnClick();
    //   return;
    // }
    if (walletAddress.value == "") {
      Get.back();
      return;
    }

    if (!signupformKey.currentState!.validate()) return;

    await removeFocusTwo();

    isLoading.value = true;

    // final Map<String, dynamic> rawData = {
    //   // "bnb_address": walletAddress.value,
    //   "bnb_address": walletAddress.value,
    //   "confirm_password": cnfPasswordController.text.trim(),
    //   "email": emailController.text.trim(),
    //   "password": passwordController.text.trim(),
    //   "termscondition": true
    // };
    final Map<String, dynamic> rawData = {
      "bnb_address": walletAddress.value,
      "confirm_password": 'Espsoft123#',
      "email": emailController.text.trim(),
      "password": 'Espsoft123#',
      "referral_address": referralIdController.text.trim(),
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

    walletAddress.value = "";
    emailController.clear();
    // passwordController.clear();
    connectedWalletController.clear();
    // cnfPasswordController.clear();
    referralIdController.clear();
  }

  @override
  void dispose() {
    super.dispose();
    isLoading.close();

    // walletAddress.close();
    walletAddress.close();
    emailController.dispose();
    connectedWalletController.dispose();
    // passwordController.dispose();
    // cnfPasswordController.dispose();
    referralIdController.dispose();
  }
}
