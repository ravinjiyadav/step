import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:pinput/pinput.dart';
import 'package:step_app/logger/app_logger.dart';
import 'package:step_app/screens/drawer_menu/wallet/screens/send_coin/send_coin_controller.dart';
import 'package:step_app/utilities/app_notifier.dart';
import 'package:step_app/utilities/app_strings.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/common_method.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/widgets/appbars/common_appbar.dart';
import 'package:step_app/widgets/buttons/custom_button.dart';
import 'package:step_app/widgets/textfield/custom_otp_field.dart';

import 'credit_otp_verify_controller.dart';

class CreditOtpVerifyScreen extends StatefulWidget {
  const CreditOtpVerifyScreen({super.key});

  @override
  State<CreditOtpVerifyScreen> createState() => _CreditOtpVerifyScreenState();
}

class _CreditOtpVerifyScreenState extends State<CreditOtpVerifyScreen> {
  final CreditVerifyOtpController controller = Get.find();

  final SendCoinController sendCoinController = Get.find();

  @override
  void initState() {
    super.initState();
    controller.emailOTPController.clear();
    controller.secondsRemainingEmail = 60;
    controller.timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (controller.secondsRemainingEmail != 0) {
        controller.secondsRemainingEmail--;
        controller.update();
      } else {
        controller.enableResendEmail = true;
        controller.update();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorUtility.bgColor,
      body: Container(
        width: getWidth(),
        height: getHeight(),
        decoration: commonDecorationImageBg(),
        child: SafeArea(
          child: GetBuilder<CreditVerifyOtpController>(
            builder: (controller) => Column(
              children: [
                onlyBackBtnappbar(),
                Expanded(
                  child: SingleChildScrollView(
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16.w),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16.0,
                            ),
                            child: Column(
                              children: [
                                SizedBox(height: 70.h),
                                Text(
                                  "Credit Transfer Verification",
                                  style: StyleUtility.ts24white600SoroFBF8FF.copyWith(
                                    fontSize: 22.sp
                                  ),
                                ),
                                SizedBox(height: 5.h),
                                Padding(
                                  padding: EdgeInsets.symmetric(
                                    horizontal: 16.w,
                                  ),
                                  child: RichText(
                                    text: TextSpan(
                                      children: [
                                        TextSpan(
                                          text:
                                              "Enter the 4-digit OTP sent to your registered email - ",
                                          style: StyleUtility
                                              .ts16white400SoroFBF8FF
                                              .copyWith(
                                                color: ColorUtility.color646466,
                                              ),
                                        ),
                                        TextSpan(
                                          // text: "xyz@gmail.com",
                                          text: sendCoinController.email,
                                          style: StyleUtility
                                              .ts16white400SoroFBF8FF,
                                        ),
                                      ],
                                    ),
                                    textAlign: TextAlign.center,
                                  ),
                                ),
                                sizedboxheight(30.h),

                                CustomOtpField(
                                  controller: controller.emailOTPController,
                                  length: 4,
                                ),

                                sizedboxheight(17.h),
                                this.controller.secondsRemainingEmail == 0
                                    ? Container()
                                    : Text(
                                        this.controller.secondsRemainingEmail >=
                                                10
                                            ? '00:${controller.secondsRemainingEmail}'
                                            : '00:0${controller.secondsRemainingEmail}',
                                        style:
                                            StyleUtility.ts16white400SoroFBF8FF,
                                      ),

                                SizedBox(height: 10.h),

                                Text(
                                  "This OTP is required to verify your Credit Transfer request.",
                                  style: StyleUtility.ts16white400SoroFBF8FF
                                      .copyWith(
                                        color: ColorUtility.color646466,
                                      ),

                                  textAlign: TextAlign.center,
                                ),

                                sizedboxheight(25.h),
                                Text(
                                  "Didn’t receive the code?",
                                  style: StyleUtility.ts14gery400Soro99999
                                      .copyWith(
                                        color: ColorUtility.color999999
                                            .withValues(alpha: 0.4),
                                      ),
                                ),
                                Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    TextButton(
                                      onPressed: controller.enableResendEmail
                                          ? this.controller.resendCodeEmail
                                          : null,
                                      child: Text(
                                        "RESEND",
                                        style: StyleUtility.ts14white400Soro
                                            .copyWith(
                                              color:
                                                  controller.enableResendEmail
                                                  ? Colors.white
                                                  : Colors.grey.withValues(
                                                      alpha: 0.8,
                                                    ),
                                            ),
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(height: 70.h),
                                CustomButton(
                                  buttonText: AppStrings.buttonContinue,
                                  isLoading:
                                      controller.isVerifyOtpLoading.value,
                                  onTap: () {
                                    if (this
                                            .controller
                                            .emailOTPController
                                            .length ==
                                        4) {
                                      controller.verifyOtpTransferApi();
                                    } else {
                                      AppNotifier.showErrorSnackBar(
                                        message: AppStrings
                                            .toastPleaseFillRequiredField,
                                      );
                                    }
                                  },
                                ),
                                SizedBox(height: 25.h),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    super.dispose();
    AppLogger.logD("Dispose call");
    controller.timer?.cancel();
  }
}
