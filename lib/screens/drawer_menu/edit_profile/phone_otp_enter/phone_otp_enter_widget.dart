import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:pinput/pinput.dart';
import 'package:step_app/screens/drawer_menu/edit_profile/phone_otp_enter/phone_otp_enter_controller.dart';
import 'package:step_app/utilities/app_strings.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/widgets/buttons/button.dart';
import 'package:step_app/widgets/textfield/custom_otp_field.dart';

Widget enterOtpPhonePinCodeFiledWidget(PhoneNoOtpEnterController controller) {
  return CustomOtpField(controller: controller.otpController);
}

// final defaultPinTheme = PinTheme(
//   width: 80.h,
//   height: 60.h,
//   textStyle: TextStyle(fontSize: 22.sp, color: ColorUtility.whiteColor),
//   margin: EdgeInsets.only(right: 8.w),
//   decoration: BoxDecoration(
//     color: ColorUtility.bgColor,
//     borderRadius: BorderRadius.circular(8.0),
//     border: Border.all(color: ColorUtility.color5C65E1, width: 1.0),
//   ),
// );

Widget verifyOtpPhoneNoVerifyBtn(PhoneNoOtpEnterController controller) {
  return Obx(
    () => Button(
      onPressed: () async {
        await controller.verifyOtpBtnClick();
      },
      isLoading: controller.isLoading.value,
      buttonName: AppStrings.buttonVerifyOTP,
    ),
  );
}

