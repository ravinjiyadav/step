import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:intl_phone_field/intl_phone_field.dart';
import 'package:intl_phone_field/phone_number.dart';
import 'package:step_app/logger/app_logger.dart';
import 'package:step_app/routes/app_routes.dart';
import 'package:step_app/routes/route_name.dart';
import 'package:step_app/screens/auth/signup/controller/signup_mobile_controller.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/common_method.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/image_utility.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/utilities/text_size_utility.dart';
import 'package:step_app/widgets/appbars/common_appbar.dart';
import 'package:step_app/widgets/buttons/custom_button.dart';

import '../../../../utilities/enum.dart';

class SignupMobileFieldScreen extends StatefulWidget {
  const SignupMobileFieldScreen({super.key});

  @override
  State<SignupMobileFieldScreen> createState() =>
      _SignupMobileFieldScreenState();
}

class _SignupMobileFieldScreenState extends State<SignupMobileFieldScreen> {
  @override
  Widget build(BuildContext context) {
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
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 16.0),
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
                                  "WhatsApp Verification",
                                  style: StyleUtility.ts24white600SoroFBF8FF,
                                ),
                                SizedBox(
                                  height: 13.h,
                                ),
                                Padding(
                                  padding:
                                      EdgeInsets.only(left: 24.w, right: 24.w),
                                  child: Text(
                                    "We need to register your phone number before  get started.",
                                    textAlign: TextAlign.center,
                                    style: StyleUtility.ts16white400SoroFBF8FF
                                        .copyWith(
                                            color: ColorUtility.color646466),
                                  ),
                                ),
                                sizedboxheight(28.h),
                                Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      Row(
                                        children: [
                                          Text('Whatsapp Number',
                                              style: StyleUtility
                                                  .ts14white400SoroFBF8FF
                                                  .copyWith(
                                                      fontSize: TextSizeUtility
                                                          .textSize16.sp))
                                        ],
                                      ),
                                      sizedboxheight(6.h),
                                      Material(
                                        borderRadius:
                                            BorderRadius.circular(5.0),
                                        color: Colors.transparent,
                                        elevation: 0,
                                        child: IntlPhoneField(
                                          controller:
                                              controller.phoneNumberController,
                                          keyboardType: TextInputType.number,
                                          showCursor: false,
                                          cursorColor: ColorUtility.colorFBF8FF,
                                          textAlign: TextAlign.start,
                                          style: StyleUtility
                                              .ts14white400SoroFBF8FF
                                              .copyWith(
                                                  fontSize: TextSizeUtility
                                                      .textSize16.sp),
                                          decoration: InputDecoration(
                                            hintText:
                                                "Enter your whatsapp number",
                                            hintStyle: StyleUtility
                                                .hintTextStyle
                                                .copyWith(
                                              color: ColorUtility.color999999,
                                              fontSize:
                                                  TextSizeUtility.textSize14.sp,
                                            ),
                                            contentPadding: EdgeInsets.only(
                                                top: 10.h,
                                                bottom: 10.h,
                                                right: 8.w),
                                            filled: true,
                                            counterText: "",
                                            fillColor: ColorUtility.color202020,
                                            border: OutlineInputBorder(
                                              borderRadius:
                                                  BorderRadius.circular(5.r),
                                              borderSide: const BorderSide(
                                                width: 1,
                                                color: ColorUtility.color202020,
                                              ),
                                            ),
                                            disabledBorder: OutlineInputBorder(
                                              borderRadius:
                                                  BorderRadius.circular(5.r),
                                              borderSide: const BorderSide(
                                                  width: 1,
                                                  color:
                                                      ColorUtility.color202020),
                                            ),
                                            enabledBorder: OutlineInputBorder(
                                              borderRadius:
                                                  BorderRadius.circular(5.r),
                                              borderSide: const BorderSide(
                                                  width: 1,
                                                  color:
                                                      ColorUtility.color202020),
                                            ),
                                            focusedBorder: OutlineInputBorder(
                                              borderRadius:
                                                  BorderRadius.circular(5.r),
                                              borderSide: const BorderSide(
                                                  width: 1,
                                                  color: ColorUtility
                                                      .color202020 // focused color
                                                  ),
                                            ),
                                            focusedErrorBorder:
                                                OutlineInputBorder(
                                              borderRadius:
                                                  BorderRadius.circular(5.r),
                                              borderSide: const BorderSide(
                                                width: 1,
                                                color: ColorUtility.colorC80000,
                                              ),
                                            ),
                                            errorBorder: OutlineInputBorder(
                                              borderRadius:
                                                  BorderRadius.circular(8.r),
                                              borderSide: BorderSide(
                                                width: 1,
                                                color: ColorUtility.colorC80000
                                                    .withOpacity(0.50),
                                              ),
                                            ),
                                          ),
                                          validator: (phone) {
                                            // Custom validation logic
                                            if (phone == null || phone.number.isEmpty) {
                                              return 'Phone number is required';
                                            }
                                            return null; // If validation passes
                                          },
                                          initialCountryCode: 'IN',
                                          languageCode: "en",
                                          dropdownIcon: const Icon(
                                            Icons.keyboard_arrow_down_outlined,
                                            color: ColorUtility.colorFBF8FF,
                                          ),
                                          dropdownIconPosition:
                                              IconPosition.trailing,
                                          dropdownTextStyle: StyleUtility
                                              .ts14white400SoroFBF8FF
                                              .copyWith(
                                                  fontSize: TextSizeUtility
                                                      .textSize16.sp),
                                          onCountryChanged: (country){
                                            controller.phoneNumberController.clear();
                                          },
                                          onChanged: (PhoneNumber value) {
                                            AppLogger.logD(
                                                "Value number${value.completeNumber}");
                                            controller.countryCode =
                                                value.countryCode;
                                            // controller.phoneNumberController.clear();
                                            // controller.countryIsoCode = value.countryISOCode;
                                            AppLogger.logD(
                                                "country code is from input number ${controller.countryCode}");
                                            controller.update();
                                          },
                                          flagsButtonPadding:
                                              EdgeInsets.only(left: 5.h),
                                        ),
                                      )
                                    ]),
                                sizedboxGetheight(0.25),
                                Column(children: [
                                  // RichText(
                                  //   text: TextSpan(
                                  //     text: 'Already have an account? ',
                                  //     style: StyleUtility.ts14gery400Soro99999,
                                  //     children: <TextSpan>[
                                  //       TextSpan(
                                  //           text: 'Login',
                                  //           recognizer: TapGestureRecognizer()
                                  //             ..onTap = () {
                                  //               Routes.loginScreen();
                                  //             },
                                  //           style: const TextStyle(
                                  //               color: ColorUtility.color56E3FF,
                                  //               decoration:
                                  //                   TextDecoration.underline,
                                  //               decorationColor:
                                  //                   ColorUtility.color56E3FF)),
                                  //     ],
                                  //   ),
                                  // ),
                                  SizedBox(
                                    height: 15.h,
                                  ),
                                  Align(
                                    alignment: Alignment.bottomCenter,
                                    child: CustomButton(
                                      buttonText: "Continue",
                                      isLoading: controller.isLoading,
                                      onTap: () {
                                        if (controller.phoneNumberController
                                                .text.length <
                                            6) {
                                          CommonMethod.showErrorSnackBar(
                                              Get.context!,
                                              "Please fill Required field");

                                          CommonMethod.hideKeyBoard(
                                              Get.context!);
                                        } else {
                                          controller.phoneBtnClick();
                                          CommonMethod.hideKeyBoard(
                                              Get.context!);
                                        }
                                      },
                                    ),
                                  ),

                                  SizedBox(height: 20.h,),
                                  Align(
                                    alignment: Alignment.bottomCenter,
                                    child: CustomButton(
                                      buttonType: ButtonType.borderType,
                                      buttonText: "Skip",
                                      onTap: () {
                                        Get.toNamed(
                                          RouteName.signUpScreen,
                                          arguments: {
                                            "isMobileSkip":true
                                          }
                                        );
                                      },
                                    ),
                                  ),
                                  SizedBox(height: 20.h,),

                                ]),
                              ])),
                        ]))))));
  }
}



