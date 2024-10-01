import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:step_app/logger/app_logger.dart';
import 'package:step_app/networking/common_show_dialogs.dart';
import 'package:step_app/networking/network_calls.dart';
import 'package:step_app/routes/app_routes.dart';
import 'package:step_app/screens/auth/signup/model/signup_email_model.dart';
import 'package:step_app/screens/auth/signup/model/signup_email_otp_model.dart';
import 'package:step_app/utilities/common_method.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/widgets/snakbar_toast.dart';

class SignupEmailController extends GetxController {
  bool isLoading = false;
  Timer? timer;
  int secondsRemainingEmail = 60;
  bool enableResendEmail = false;

  final GlobalKey<FormState> emailformKey = GlobalKey<FormState>();
  final TextEditingController emailController = TextEditingController();

  TextEditingController emailOTPController = TextEditingController();

  void resendCodeEmail() {
    secondsRemainingEmail = 60;
    enableResendEmail = false;
    update();
    showToast("OTP Sent");
  }

  @override
  dispose() {
    timer!.cancel();
    super.dispose();
  }

  @override
  void onClose() {
    timer?.cancel();
    super.onClose();
  }

/////////////////////////Email

  Rx<SignupEmailModel> emailDataModel = SignupEmailModel().obs;
  Rx<SignupEmailOTPModel> emailOTPDataModel = SignupEmailOTPModel().obs;

  Future<void> signupEmailBtnClick() async {
    if (!emailformKey.currentState!.validate()) return;
    await removeFocusTwo();
    isLoading = true;
    final Map<String, dynamic> rawData = {
      "email": emailController.text.trim(),
    };
    printDebugCustom('signup raw data==>$rawData');
    final Map res = await NetworkCalls.generateEmailRegistrationOtp(rawData);

    if (res["success"]) {
      // final emailToken = res["data"][0]['token'] ?? {};

      emailDataModel.value = SignupEmailModel.fromJson(res);
      update();
      CommonMethod.showSuccessToast(msg: res["msg"] ?? "");
      Routes.signupEmailOTPScreen();
    } else {
      showdialogApiError(res["msg"]);
    }
    isLoading = false;
  }

/////////////////////////Email OTP

  Future<void> signupEmailOTPVerifyBtnClick() async {
    await removeFocusTwo();
    isLoading = true;
    final Map<String, dynamic> rawData = {
      "token": emailDataModel.value.data![0].token,
      "otp": emailOTPController.text.trim()
    };
    printDebugCustom('signup raw data==>$rawData');
    final Map<String, dynamic> res =
        await NetworkCalls.verifyEmailRegistrationOtp(rawData);
    if (res["success"] == true) {
      emailOTPDataModel.value = SignupEmailOTPModel.fromJson(res);
      update();
      CommonMethod.showSuccessToast(msg: res["msg"] ?? "");
      Routes.signupMobileFieldScreen();
      emailOTPController.text == '';
    } else {
      showdialogApiError(res["msg"]);
    }
    isLoading = false;
  }
}
