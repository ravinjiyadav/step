import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:step_app/routes/app_routes.dart';
import 'package:step_app/user_controller/user_controller.dart';
import '../../../../networking/common_show_dialogs.dart';
import '../../../../networking/network_calls.dart';
import '../../../../utilities/common_method.dart';
import '../../../../utilities/const_funtions.dart';

class EmailEnterForVerifyController extends GetxController {
  RxBool isLoading = false.obs;

  GlobalKey<FormState> formKey = GlobalKey();
  TextEditingController emailController = TextEditingController();

  @override
  void onInit() {
    super.onInit();
    final UserController userController = Get.find();
    emailController.text = userController.userData.value.email;
    printDebugCustom(
        'init callemailController.text -->${emailController.text}');
  }

  // ----------- SEND / RESENT OTP BTN CLICK ------------
  Future<void> sendOtpBtnClick() async {
    // Routes.otpEnterForVerifyScreen();
    // return;

    await removeFocusTwo();

    if (!formKey.currentState!.validate()) return;
    isLoading.value = true;

    final Map<String, dynamic> rawData = {
      "email": emailController.text.trim(),
    };

    final Map res = await NetworkCalls.sendEmailOtp(rawData);

    if (res["success"]) {
      CommonMethod.showSuccessToast(msg: "Check your inbox for the OTP");

      // otp enter screen
      Routes.otpEnterForVerifyScreen(emailController.text.trim());
    } else {
      showdialogApiError(res["msg"]);
    }

    isLoading.value = false;
  }
}
