import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:otp_timer_button/otp_timer_button.dart';
import 'package:pinput/pinput.dart';
import 'package:step_app/logger/app_logger.dart';
import 'package:step_app/screens/drawer_menu/edit_profile/phone_otp_enter/phone_otp_enter_controller.dart';
import 'package:step_app/utilities/app_strings.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/widgets/buttons/button.dart';
import 'package:step_app/widgets/textfield/custom_otp_field.dart';

Widget enterOtpPhonePinCodeFiledWidget(PhoneNoOtpEnterController controller) {
  return CustomOtpField(controller: controller.otpController);
  
  // Pinput(
  //   controller: controller.otpController,
  //   length: 6,
  //   defaultPinTheme: defaultPinTheme,
  //   keyboardType: TextInputType.number,
  //   onSubmitted: (String pin) {
  //     controller.otpController.text = pin;
  //   },
  //   onCompleted: (pin) {
  //     AppLogger.logD('onCompleted: $pin');
  //   },
  //   onChanged: (value) {
  //     AppLogger.logD('onChanged: $value');
  //   },
  //   focusedPinTheme: defaultPinTheme.copyDecorationWith(
  //       border: Border.all(color: ColorUtility.colorC8219C, width: 2.0)),
  //   submittedPinTheme: defaultPinTheme.copyDecorationWith(
  //       border: Border.all(color: ColorUtility.colorC8219C, width: 2.0)),
  //   errorPinTheme: defaultPinTheme.copyBorderWith(
  //     border: Border.all(color: Colors.redAccent),
  //   ),
  //   pinputAutovalidateMode: PinputAutovalidateMode.disabled,
  // );

}

final defaultPinTheme = PinTheme(
  width: 80.h,
  height: 60.h,
  textStyle: TextStyle(
    fontSize: 22.sp,
    color: ColorUtility.whiteColor,
  ),
  // padding: EdgeInsets.only(right: 8.w),
  margin: EdgeInsets.only(right: 8.w),
  decoration: BoxDecoration(
      color: ColorUtility.bgColor,
      borderRadius: BorderRadius.circular(8.0),
      border: Border.all(color: ColorUtility.color5C65E1, width: 1.0)),
);

Widget verifyOtpPhoneNoVerifyBtn(PhoneNoOtpEnterController controller) {
  return Obx(() => Button(
        onPressed: () async {
          await controller.verifyOtpBtnClick();
        },
        isLoading: controller.isLoading.value,
        buttonName: AppStrings.buttonVerifyOTP,
      ));
}

Widget resentOtpPhoneBtn(PhoneNoOtpEnterController controller) {
  return OtpTimerButton(
    onPressed: () {
      AppLogger.logD('resent btn click');
      // controller.reSendOtpBtnClick();
    },
    buttonType: ButtonType.text_button,
    loadingIndicator: const CircularProgressIndicator(
      strokeWidth: 2,
      color: ColorUtility.color5C65E1,
    ),
    text: Text(
      'Resend OTP',
      style: StyleUtility.ts14white400Soro.copyWith(
          // color: ColorUtility.color5C65E1,
          ),
    ),
    duration: 60,
  );
}
