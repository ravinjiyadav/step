import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:step_app/logger/app_logger.dart';
import 'package:step_app/networking/common_show_dialogs.dart';
import 'package:step_app/networking/network_calls.dart';
import 'package:step_app/routes/app_routes.dart';
import 'package:step_app/screens/auth/signup/controller/signup_email_controller.dart';
import 'package:step_app/utilities/common_method.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/widgets/snakbar_toast.dart';

class SignupMobileController extends GetxController {
  bool isLoading = false;

  // RxBool isLoading = false.obs;
  var phoneNumber = ''.obs;
  var countryCode = '+91'.obs;

  Timer? timer;
  int secondsRemainingMobile = 60;
  bool enableResendMobile = false;

  TextEditingController mobileOTPController = TextEditingController();
  final TextEditingController phoneNumberController = TextEditingController();
  void resendCodeMobile() {
    secondsRemainingMobile = 60;
    enableResendMobile = false;
    update();
    showToast("Mobile OTP Sent");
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

  void updatePhoneNumber(String number, String code) {
    phoneNumber.value = number;
    countryCode.value = code;
  }

  GlobalKey<FormState> formKey = GlobalKey();

  final SignupEmailController sigupEmailController = Get.find();

  Future<void> phoneBtnClick() async {
    await removeFocusTwo();

    final Map<String, dynamic> rawData = {
      "token": sigupEmailController.emailOTPDataModel.value.data![0].token,
      "phone": phoneNumberController.text.trim()
    };
    isLoading = true;
    update();
    final Map res = await NetworkCalls.signUpPhoneNumberVerifyApi(rawData);
    AppLogger.logD("SignUp mobile Api res $res");

    if (res["success"]) {
      CommonMethod.showSuccessToast(msg: res["msg"]);
      Routes.signupMobileFieldOTPScreen();
    } else {
      showdialogApiError(res["msg"]);
    }

    isLoading = false;
    update();
  }
}
