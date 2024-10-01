import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:step_app/widgets/snakbar_toast.dart';

class SignupMobileController extends GetxController {
  bool isLoading = false;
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
}
