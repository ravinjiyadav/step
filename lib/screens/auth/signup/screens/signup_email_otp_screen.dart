import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:otp_timer_button/otp_timer_button.dart';
import 'package:pinput/pinput.dart';
import 'package:step_app/logger/app_logger.dart';
import 'package:step_app/screens/auth/signup/controller/signup_email_controller.dart';
import 'package:step_app/utilities/app_notifier.dart';
import 'package:step_app/utilities/app_strings.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/common_method.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/image_utility.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/utilities/text_size_utility.dart';
import 'package:step_app/widgets/appbars/common_appbar.dart';
import 'package:step_app/widgets/buttons/custom_button.dart';

class SignupEmailOTPScreen extends StatefulWidget {
  const SignupEmailOTPScreen({super.key});

  @override
  State<SignupEmailOTPScreen> createState() => _SignupEmailOTPScreenState();
}

class _SignupEmailOTPScreenState extends State<SignupEmailOTPScreen> {
  final SignupEmailController controler = Get.find();

  @override
  void initState() {
    super.initState();
    controler.emailOTPController.clear();
    controler.secondsRemainingEmail = 60;
    controler.timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (controler.secondsRemainingEmail != 0) {
        controler.secondsRemainingEmail--;
        controler.update();
      } else {
        controler.enableResendEmail = true;
        controler.update();
      }
    });
  }

  OtpTimerButtonController otpTimerButtonController =
      OtpTimerButtonController();

  @override
  Widget build(BuildContext context) {
    final defaultPinTheme = PinTheme(
      width: 44.w,
      height: 44.h,
      textStyle: TextStyle(
        fontSize: 18.sp,
        color: ColorUtility.whiteColor,
      ),
      margin: EdgeInsets.only(right: 8.w),
      decoration: BoxDecoration(
        color: ColorUtility.color202020,
        borderRadius: BorderRadius.circular(4.r),
      ),
    );

    return Scaffold(
        backgroundColor: ColorUtility.bgColor,
        body: Container(
            width: getWidth(),
            height: getHeight(),
            decoration: commonDecorationImageBg(),
            child: SafeArea(
                child: GetBuilder<SignupEmailController>(
                    builder: (controller) => Column(children: [
                          onlyBackBtnappbar(),
                          Expanded(
                            child: SingleChildScrollView(
                              child: Padding(
                                  padding:
                                      EdgeInsets.symmetric(horizontal: 16.w),
                                  child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      children: [
                                        Padding(
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 16.0),
                                          child: Column(children: [
                                            Image.asset(
                                              ImageUtility.logo,
                                              width: 80.w,
                                              fit: BoxFit.contain,
                                            ),
                                            Image.asset(
                                              ImageUtility.stepMintTextImage,
                                              width: 95.w,
                                              fit: BoxFit.fill,
                                            ),
                                            SizedBox(
                                              height: 5.h,
                                            ),
                                            Padding(
                                              padding: EdgeInsets.symmetric(
                                                  horizontal: 8.w),
                                              child: Text(
                                                "Transform Steps into\nStrength & Rewards",
                                                style: StyleUtility
                                                    .soraRegularWhiteTextStyle
                                                    .copyWith(
                                                        fontSize:
                                                            TextSizeUtility
                                                                .textSize16.sp,
                                                        color: ColorUtility
                                                            .colorFFFFF
                                                            .withValues(
                                                                alpha: 0.70)),
                                                textAlign: TextAlign.center,
                                              ),
                                            ),
                                            SizedBox(
                                              height: 24.h,
                                            ),
                                            Text(
                                              "OTP Verification",
                                              style: StyleUtility
                                                  .ts24white600SoroFBF8FF,
                                            ),
                                            SizedBox(
                                              height: 5.h,
                                            ),
                                            Padding(
                                              padding: EdgeInsets.symmetric(
                                                  horizontal: 16.w),
                                              child: RichText(
                                                text: TextSpan(children: [
                                                  TextSpan(
                                                    text:
                                                        "We’ve sent a verification code to your email - ",
                                                    style: StyleUtility
                                                        .ts16white400SoroFBF8FF
                                                        .copyWith(
                                                            color: ColorUtility
                                                                .color646466),
                                                  ),
                                                  TextSpan(
                                                      text: controller
                                                          .emailController.text,
                                                      style: StyleUtility
                                                          .ts16white400SoroFBF8FF)
                                                ]),
                                                textAlign: TextAlign.center,
                                              ),
                                            ),
                                            sizedboxheight(30.h),
                                            Pinput(
                                              controller:
                                                  controller.emailOTPController,
                                              length: 6,
                                              animationDuration:
                                                  const Duration(seconds: 1),
                                              defaultPinTheme: defaultPinTheme,
                                              keyboardType:
                                                  TextInputType.number,
                                              onSubmitted: (String pin) {
                                                controller.emailOTPController
                                                    .text = pin;
                                              },
                                              onCompleted: (pin) {
                                                AppLogger.logD(
                                                    'onCompleted: $pin');
                                              },
                                              onChanged: (value) {
                                                AppLogger.logD(
                                                    'onChanged: $value');
                                              },
                                              focusedPinTheme: defaultPinTheme
                                                  .copyDecorationWith(),
                                              submittedPinTheme: defaultPinTheme
                                                  .copyDecorationWith(),
                                              errorPinTheme: defaultPinTheme
                                                  .copyBorderWith(
                                                border: Border.all(
                                                    color: Colors.redAccent),
                                              ),
                                              pinputAutovalidateMode:
                                                  PinputAutovalidateMode
                                                      .disabled,
                                            ),
                                            sizedboxheight(17.h),
                                            controler.secondsRemainingEmail == 0
                                                ? Container()
                                                : Text(
                                                    controler.secondsRemainingEmail >=
                                                            10
                                                        ? '00:${controller.secondsRemainingEmail}'
                                                        : '00:0${controller.secondsRemainingEmail}',
                                                    style: StyleUtility
                                                        .ts16white400SoroFBF8FF),
                                            sizedboxheight(25.h),
                                            Text(
                                              "I didn't receive any code.",
                                              style: StyleUtility
                                                  .ts14gery400Soro99999
                                                  .copyWith(
                                                      color: ColorUtility
                                                          .color999999
                                                          .withValues(
                                                              alpha: 0.4)),
                                            ),
                                            Column(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.center,
                                              children: [
                                                TextButton(
                                                  onPressed: controller
                                                          .enableResendEmail
                                                      ? controler
                                                          .resendCodeEmail
                                                      : null,
                                                  child: Text("RESEND",
                                                      style: StyleUtility
                                                          .ts14white400Soro
                                                          .copyWith(
                                                              color: controller
                                                                      .enableResendEmail
                                                                  ? Colors.white
                                                                  : Colors.grey
                                                                      .withValues(
                                                                          alpha:
                                                                              0.8))),
                                                ),
                                              ],
                                            ),
                                            SizedBox(
                                              height: 100.h,
                                            ),
                                            CustomButton(
                                              buttonText:
                                                  AppStrings.buttonContinue,
                                              isLoading: controller.isLoading,
                                              onTap: () {
                                                if (controler.emailOTPController
                                                        .length ==
                                                    6) {
                                                  controller
                                                      .signupEmailOTPVerifyBtnClick();
                                                } else {
                                                  AppNotifier.showErrorSnackBar(
                                                      message: AppStrings
                                                          .toastPleaseFillRequiredField);
                                                  // CommonMethod.showErrorMsg(
                                                  //    msg:
                                                  //     "Please fill Required field");
                                                }
                                              },
                                            ),
                                            SizedBox(
                                              height: 25.h,
                                            ),
                                          ]),
                                        ),
                                        //  sizedboxGetheight(0.20),
                                        //   Column(
                                        //     children: [
                                        //       SizedBox(
                                        //         height: 15.h,
                                        //       ),
                                        //       Align(
                                        //         alignment: Alignment.bottomCenter,
                                        //         child: CustomButton(
                                        //           buttonText: "Continue",
                                        //           isLoading: controller.isLoading,
                                        //           onTap: () {
                                        //             if (controler
                                        //                     .emailOTPController
                                        //                     .length ==
                                        //                 6) {
                                        //               controller
                                        //                   .signupEmailOTPVerifyBtnClick();
                                        //             } else {
                                        //               CommonMethod.showErrorSnackBar(
                                        //                   Get.context!,
                                        //                   "Please fill Required field");
                                        //             }
                                        //           },
                                        //         ),
                                        //       ),
                                        //       SizedBox(
                                        //         height: 25.h,
                                        //       ),
                                        //     ],
                                        //   )
                                      ])),
                            ),
                          )
                        ])))));
  }

  @override
  void dispose() {
    super.dispose();
    AppLogger.logD("Dispose call");
    controler.timer?.cancel();
  }
}
