import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:step_app/logger/app_logger.dart';
import 'package:step_app/networking/common_show_dialogs.dart';
import 'package:step_app/networking/network_calls.dart';
import 'package:step_app/routes/app_routes.dart';
import 'package:step_app/screens/auth/signup/controller/signup_email_controller.dart';
import 'package:step_app/screens/auth/signup/model/sign_up_mobile_model.dart';
import 'package:step_app/screens/auth/signup/model/sign_up_mobile_otp_model.dart';
import 'package:step_app/utilities/app_notifier.dart';
import 'package:step_app/utilities/const_funtions.dart';

class SignupMobileController extends GetxController {
  bool isLoading = false;

  // RxBool isLoading = false.obs;
  // var phoneNumber = ''.obs;
  String? countryCode;

  Timer? timer;
  int secondsRemainingMobile = 60;
  bool enableResendMobile = false;

  TextEditingController mobileOTPController = TextEditingController();
  final TextEditingController phoneNumberController = TextEditingController();

  void resendCodeMobile() {
    secondsRemainingMobile = 60;
    enableResendMobile = false;
    update();
    resendMobileOTP();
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

  GlobalKey<FormState> formKey = GlobalKey();

  Rx<SignupMobileModel> mobileDataModel = SignupMobileModel().obs;
  Rx<SignupMobileOTPModel> mobileOTPDataModel = SignupMobileOTPModel().obs;

  final SignupEmailController sigupEmailController = Get.find();

/////////////////////////////////////Mobile Api
  Future<void> phoneBtnClick() async {
    await removeFocusTwo();

    isLoading = true;
    update();

    final Map<String, dynamic> rawData = {
      "token": sigupEmailController.emailOTPDataModel.value.data![0].token,
      "phone": phoneNumberController.text.trim(),
      "countryCode": countryCode
    };

    final Map res = await NetworkCalls.signUpPhoneNumberVerifyApi(rawData);

    AppLogger.logD("SignUp mobile Api res $res");

    if (res["success"]) {
      mobileDataModel.value = SignupMobileModel.fromJson(res);
      // CommonMethod.showSuccessToast(msg: res["msg"]);
      AppNotifier.showSuccessSnackBar(message: res["msg"]);
      Routes.signupMobileFieldOTPScreen();
    } else {
      showdialogApiError(res["msg"]);
    }

    isLoading = false;
    update();
  }

/////////////////////////Mobile OTP

  Future<void> signupEmailOTPVerifyBtnClick() async {
    await removeFocusTwo();
    isLoading = true;
    update();

    final Map<String, dynamic> rawData = {
      "token": mobileDataModel.value.data![0].token,
      "otp": mobileOTPController.text.trim()
    };
    final Map<String, dynamic> res =
        await NetworkCalls.signUpPhoneNumberOTPVerifyApi(rawData);

    if (res["success"] == true) {
      mobileOTPDataModel.value = SignupMobileOTPModel.fromJson(res);
      update();
      // CommonMethod.showSuccessToast(msg: res["msg"] ?? "");
      AppNotifier.showSuccessSnackBar(message:  res["msg"] ?? "");
      Routes.signUpScreen();
    } else {
      showdialogApiError(res["msg"]);
    }
    isLoading = false;
    update();
  }

////////////////////////Resend OTp
  Future<void> resendMobileOTP() async {
    await removeFocusTwo();
    final Map<String, dynamic> rawData = {
      "token": sigupEmailController.emailOTPDataModel.value.data![0].token,
      "phone": phoneNumberController.text.trim(),
      "countryCode": countryCode
    };
    printDebugCustom('resendOtp==>$rawData');
    final Map res = await NetworkCalls.signUpPhoneNumberVerifyApi(rawData);
    if (res["success"]) {
      mobileDataModel.value = SignupMobileModel.fromJson(res);
      update();
      // CommonMethod.showSuccessToast(msg: res["msg"] ?? "");
      AppNotifier.showSuccessSnackBar(message: res["msg"] ?? "");
    } else {
      showdialogApiError(res["msg"]);
    }
  }
}
