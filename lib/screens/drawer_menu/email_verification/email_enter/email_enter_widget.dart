import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:step_app/widgets/buttons/button.dart';
import '../../../../utilities/textfield.dart';
import '../../../../widgets/textfield/validations_field.dart';
import 'email_enter_controller.dart';

Widget emailFieldEmailVerify(EmailEnterForVerifyController controller) {
  return SimpleTextField(
      inputTextHeader: "Email Address",
      validators: validateEmail,
      controller: controller.emailController,
      // fillColor: Colors.white,
      hintText: "Enter your email address");
}

Widget sendOtpEmailVerifyBtn(EmailEnterForVerifyController controller) {
  return Obx(() => Button(
        onPressed: () async {
          await controller.sendOtpBtnClick();
        },
        isLoading: controller.isLoading.value,
        buttonName: 'Send OTP',
      ));
}
