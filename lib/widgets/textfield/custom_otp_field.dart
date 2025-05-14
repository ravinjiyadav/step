import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pinput/pinput.dart';
import 'package:step_app/logger/app_logger.dart';
import 'package:step_app/utilities/color_utility.dart';

class CustomOtpField extends StatelessWidget {
  final TextEditingController controller;
  final int? length;
  CustomOtpField({
    super.key,
    required this.controller,
    this.length,
  });

  final defaultPinTheme = PinTheme(
    width: 47.w,
    height: 44.h,
    textStyle: TextStyle(
      fontSize: 16.sp,
      color: ColorUtility.whiteColor,
    ),
    margin: EdgeInsets.only(right: 8.w),
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(8.r),
      border: Border.all(color: ColorUtility.color686868, width: 1.w),
    ),
  );
  @override
  Widget build(BuildContext context) {
    return Pinput(
      controller: controller,
      length: length ?? 6,
      animationDuration: const Duration(seconds: 1),
      defaultPinTheme: defaultPinTheme,
      keyboardType: TextInputType.number,
      onSubmitted: (String pin) {
        // controller.emailOTPController.text = pin;
        controller.text = pin;
      },
      onCompleted: (pin) {
        AppLogger.logD('onCompleted: $pin');
      },
      onChanged: (value) {
        AppLogger.logD('onChanged: $value');
      },
      focusedPinTheme: defaultPinTheme.copyDecorationWith(
        border: Border.all(color: ColorUtility.colorEEEEEE, width: 1.w),
      ),
      submittedPinTheme: defaultPinTheme.copyDecorationWith(
        border: Border.all(color: ColorUtility.colorEEEEEE, width: 1.w),
      ),
      disabledPinTheme:
          defaultPinTheme.copyDecorationWith(color: ColorUtility.color686868),
      followingPinTheme: defaultPinTheme.copyDecorationWith(),
      errorPinTheme: defaultPinTheme.copyBorderWith(
        border: Border.all(color: Colors.redAccent),
      ),
      pinputAutovalidateMode: PinputAutovalidateMode.disabled,
    );
  }
}
