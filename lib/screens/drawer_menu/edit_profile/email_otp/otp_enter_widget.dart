import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:pinput/pinput.dart';
import 'package:step_app/logger/app_logger.dart';
import 'package:step_app/utilities/app_strings.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/style_utility.dart';
import '../../../../widgets/buttons/button.dart';
import 'package:otp_timer_button/otp_timer_button.dart';
import 'otp_enter_controller.dart';

Widget enterOtpPinCodeFiledWidget(OtpEnterForEmailVerifyController controller) {
  return Pinput(
    controller: controller.otpController,
    length: 4,
   // animationDuration: const Duration(seconds: 1),
    // focusNode: controller.focusNode,
    // listenForMultipleSmsOnAndroid: true,
    defaultPinTheme: defaultPinTheme,
    keyboardType: TextInputType.number,
    onSubmitted: (String pin) {
      controller.otpController.text = pin;
    },
    onCompleted: (pin) {
      AppLogger.logD('onCompleted: $pin');
    },
    onChanged: (value) {
      AppLogger.logD('onChanged: $value');
    },
    focusedPinTheme: defaultPinTheme.copyDecorationWith(
        border: Border.all(color: ColorUtility.colorC8219C, width: 2.0)),
    submittedPinTheme: defaultPinTheme.copyDecorationWith(
        border: Border.all(color: ColorUtility.colorC8219C, width: 2.0)),
    errorPinTheme: defaultPinTheme.copyBorderWith(
      border: Border.all(color: Colors.redAccent),
    ),
    pinputAutovalidateMode: PinputAutovalidateMode.disabled,
  );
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

Widget verifyOtpEmailVerifyBtn(OtpEnterForEmailVerifyController controller) {
  return Obx(() => Button(
        onPressed: () async {
          await controller.verifyOtpBtnClick();
        },
        isLoading: controller.isLoading.value,
        buttonName: AppStrings.buttonVerifyOTP,
      ));
}

// Widget resentOtpBtn() {
//   return Align(
//     // alignment: Alignment.topLeft,
//     child: TextButton(
//         onPressed: () {
//           // showdialogForgotPassword();
//         },
//         style: TextButton.styleFrom(
//             padding: const EdgeInsets.symmetric(horizontal: 0),
//             minimumSize: Size(50.w, 30.h),
//             tapTargetSize: MaterialTapTargetSize.shrinkWrap,
//             alignment: Alignment.centerLeft),
//         child: Text(
//           'Resend OTP',
//           style: StyleUtility.ts14white400Soro.copyWith(
//               // color: ColorUtility.color5C65E1,
//               ),
//         )),
//   );
// }
Widget resentOtpBtn(OtpEnterForEmailVerifyController controller) {
  return OtpTimerButton(
    onPressed: () {
      AppLogger.logD('resent btn click');
      controller.reSendOtpBtnClick();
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
