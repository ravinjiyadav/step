import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:step_app/widgets/snakbar_toast.dart';

class SignupEmailController extends GetxController {
  Timer? timer;
  int secondsRemainingEmail = 60;
  bool enableResendEmail = false;

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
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
}
