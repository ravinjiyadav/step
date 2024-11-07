import 'dart:async';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:otp_timer_button/otp_timer_button.dart';
import 'package:pinput/pinput.dart';
import 'package:step_app/logger/app_logger.dart';
import 'package:step_app/routes/app_routes.dart';
import 'package:step_app/screens/auth/signup/controller/signup_mobile_controller.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/common_method.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/image_utility.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/widgets/appbars/common_appbar.dart';
import 'package:step_app/widgets/buttons/custom_button.dart';

class SignupMobileFieldOTPScreen extends StatefulWidget {
  const SignupMobileFieldOTPScreen({super.key});

  @override
  State<SignupMobileFieldOTPScreen> createState() =>
      _SignupMobileFieldOTPScreenState();
}

class _SignupMobileFieldOTPScreenState
    extends State<SignupMobileFieldOTPScreen> {
  final SignupMobileController controler = Get.find();

  @override
  void initState() {
    super.initState();

    controler.mobileOTPController.clear();
    controler.secondsRemainingMobile = 60;

    controler.timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (controler.secondsRemainingMobile != 0) {
        controler.secondsRemainingMobile--;
        controler.update();
      } else {
        controler.enableResendMobile = true;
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
        body: Container(
            width: getWidth(),
            height: getHeight(),
            decoration: commonDecorationImageBg(),
            child: SafeArea(
                child: GetBuilder<SignupMobileController>(
                    builder: (controller) => SingleChildScrollView(
                            child: Column(children: [
                          onlyBackBtnappbar(),
                          Padding(
                              padding: EdgeInsets.symmetric(horizontal: 16.w),
                              child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.center,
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
                                        sizedboxheight(50.h),
                                        Text(
                                          "OTP Verification",
                                          style: StyleUtility
                                              .ts24white600SoroFBF8FF,
                                        ),
                                        SizedBox(
                                          height: 5.h,
                                        ),
                                        Padding(
                                          padding: EdgeInsets.all(8.w),
                                          child: RichText(
                                            text: TextSpan(children: [
                                              TextSpan(
                                                text:
                                                    "Enter the code from the whatsapp we sent to",
                                                style: StyleUtility
                                                    .ts16white400SoroFBF8FF
                                                    .copyWith(
                                                        color: ColorUtility
                                                            .color646466),
                                              ),
                                              TextSpan(
                                                  text:
                                                      " ${controller.countryCode}${controller.phoneNumberController.text}",
                                                  style: StyleUtility
                                                      .ts16white400SoroFBF8FF),
                                            ]),
                                            textAlign: TextAlign.center,
                                          ),
                                        ),
                                        sizedboxheight(30.h),
                                        Pinput(
                                          controller:
                                              controller.mobileOTPController,
                                          length: 6,
                                          animationDuration:
                                              const Duration(seconds: 1),
                                          defaultPinTheme: defaultPinTheme,
                                          keyboardType: TextInputType.number,
                                          onSubmitted: (String pin) {
                                            controller
                                                .mobileOTPController.text = pin;
                                          },
                                          onCompleted: (pin) {
                                            printDebugCustom(
                                                'onCompleted: $pin');
                                          },
                                          onChanged: (value) {
                                            printDebugCustom(
                                                'onChanged: $value');
                                          },
                                          focusedPinTheme: defaultPinTheme
                                              .copyDecorationWith(),
                                          submittedPinTheme: defaultPinTheme
                                              .copyDecorationWith(),
                                          errorPinTheme:
                                              defaultPinTheme.copyBorderWith(
                                            border: Border.all(
                                                color: Colors.redAccent),
                                          ),
                                          pinputAutovalidateMode:
                                              PinputAutovalidateMode.disabled,
                                        ),
                                        sizedboxheight(17.h),
                                        // Text(
                                        //     controler.secondsRemainingMobile >=
                                        //             10
                                        //         ? '00:${controller.secondsRemainingMobile}'
                                        //         : '00:0${controller.secondsRemainingMobile}',
                                        //     // '${controller.secondsRemaining}',
                                        //     style: StyleUtility
                                        //         .ts16white400SoroFBF8FF),
                                        controler.secondsRemainingMobile == 0
                                            ? Container()
                                            : Text(
                                                controler.secondsRemainingMobile >=
                                                        10
                                                    ? '00:${controller.secondsRemainingMobile}'
                                                    : '00:0${controller.secondsRemainingMobile}',
                                                style: StyleUtility
                                                    .ts16white400SoroFBF8FF),

                                        sizedboxheight(25.h),

                                        Text(
                                          "I didn't receive any code. ",
                                          style: StyleUtility
                                              .ts14gery400Soro99999
                                              .copyWith(
                                                  color: ColorUtility
                                                      .color999999
                                                      .withOpacity(0.4)),
                                        ),

                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            TextButton(
                                              onPressed: controller
                                                      .enableResendMobile
                                                  ? controler.resendCodeMobile
                                                  : null,
                                              child: Text("RESEND",
                                                  style: StyleUtility
                                                      .ts14white400Soro
                                                      .copyWith(
                                                          color: controller
                                                                  .enableResendMobile
                                                              ? Colors.white
                                                              : Colors.grey
                                                                  .withOpacity(
                                                                      0.8))),
                                            ),
                                          ],
                                        ),
                                      ]),
                                    ),
                                    sizedboxGetheight(0.175),
                                    Column(
                                      children: [
                                        // RichText(
                                        //   text: TextSpan(
                                        //     text: 'Already have an account? ',
                                        //     style: StyleUtility
                                        //         .ts14gery400Soro99999,
                                        //     children: <TextSpan>[
                                        //       TextSpan(
                                        //           text: 'Login',
                                        //           recognizer:
                                        //               TapGestureRecognizer()
                                        //                 ..onTap = () {
                                        //                   Routes.loginScreen();
                                        //                 },
                                        //           style: const TextStyle(
                                        //               color: ColorUtility
                                        //                   .color56E3FF,
                                        //               decoration: TextDecoration
                                        //                   .underline,
                                        //               decorationColor:
                                        //                   ColorUtility
                                        //                       .color56E3FF)),
                                        //     ],
                                        //   ),
                                        // ),
                                        SizedBox(
                                          height: 15.h,
                                        ),
                                        Align(
                                          alignment: Alignment.bottomCenter,
                                          child: CustomButton(
                                            isLoading: controller.isLoading,
                                            buttonText: "Continue",
                                            onTap: () {
                                              if (controler.mobileOTPController
                                                      .length ==
                                                  6) {
                                                controller
                                                    .signupEmailOTPVerifyBtnClick();

                                                CommonMethod.hideKeyBoard(
                                                    Get.context!);
                                              } else {
                                                CommonMethod.showErrorSnackBar(
                                                    Get.context!,
                                                    "Please fill Required field");
                                                CommonMethod.hideKeyBoard(
                                                    Get.context!);
                                              }
                                            },
                                          ),
                                        )
                                      ],
                                    )
                                  ]))
                        ]))))));
  }

  @override
  void dispose() {
    super.dispose();
    AppLogger.logD("Dispose call");
    controler.timer?.cancel();
  }
}
