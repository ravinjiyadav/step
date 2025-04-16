import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/logger/app_logger.dart';
import 'package:step_app/routes/route_name.dart';
import 'package:step_app/screens/auth/signup/controller/signup_mobile_controller.dart';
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
import 'package:step_app/widgets/textfield/phone_number_field.dart';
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
                                SizedBox(
                                  height: 5.h,
                                ),
                                Padding(
                                  padding:
                                      EdgeInsets.symmetric(horizontal: 8.w),
                                  child: Text(
                                    "Transform Steps into\nStrength & Rewards",
                                    style: StyleUtility
                                        .soraRegularWhiteTextStyle
                                        .copyWith(
                                            fontSize:
                                                TextSizeUtility.textSize16.sp,
                                            color: ColorUtility.colorFFFFF
                                                .withValues(alpha: 0.70)),
                                    textAlign: TextAlign.center,
                                  ),
                                ),
                                SizedBox(
                                  height: 24.h,
                                ),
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
                                        CrossAxisAlignment.start,
                                    children: [
                                      PhoneNumberTextField(
                                        controller:
                                            controller.phoneNumberController,
                                        title: "Whatsapp Number",
                                        hintText: AppStrings
                                            .hintEnterYourWhatsappNumber,
                                        initialCountryCode: 'IN',
                                        enabledBorderColor:
                                            ColorUtility.color202020,
                                        focusedBorderColor:
                                            ColorUtility.color202020,
                                        fillColor: ColorUtility.color202020,
                                        onCountryChanged: (country) {
                                          controller.phoneNumberController
                                              .clear();
                                          return null;
                                        },
                                        onChanged: (value) {
                                          AppLogger.logD(
                                              "Value number${value!.completeNumber}");
                                          controller.countryCode =
                                              value.countryCode;
                                          // controller.phoneNumberController.clear();
                                          // controller.countryIsoCode = value.countryISOCode;
                                          AppLogger.logD(
                                              "country code is from input number ${controller.countryCode}");
                                          controller.update();
                                          return null;
                                        },
                                      )
                                      // Text('Whatsapp Number',
                                      //     style: StyleUtility
                                      //         .ts14white400SoroFBF8FF
                                      //         .copyWith(
                                      //             fontSize: TextSizeUtility
                                      //                 .textSize16.sp)),
                                      // sizedboxheight(6.h),
                                      //   Material(
                                      //     borderRadius:
                                      //         BorderRadius.circular(5.0),
                                      //     color: Colors.transparent,
                                      //     elevation: 0,
                                      //     child: IntlPhoneField(
                                      //       controller:
                                      //           controller.phoneNumberController,
                                      //       inputFormatters: [
                                      //         FilteringTextInputFormatter
                                      //             .digitsOnly, // Allows only digits
                                      //       ],
                                      //       keyboardType: TextInputType.number,
                                      //       showCursor: false,
                                      //       cursorColor: ColorUtility.colorFBF8FF,
                                      //       textAlign: TextAlign.start,
                                      //       style: StyleUtility
                                      //           .ts14white400SoroFBF8FF
                                      //           .copyWith(
                                      //               fontSize: TextSizeUtility
                                      //                   .textSize16.sp),
                                      //       decoration: InputDecoration(
                                      //         hintText:
                                      //             "Enter your whatsapp number",
                                      //         hintStyle: StyleUtility
                                      //             .hintTextStyle
                                      //             .copyWith(
                                      //           color: ColorUtility.color999999,
                                      //           fontSize:
                                      //               TextSizeUtility.textSize14.sp,
                                      //         ),
                                      //         contentPadding: EdgeInsets.only(
                                      //             top: 10.h,
                                      //             bottom: 10.h,
                                      //             right: 8.w),
                                      //         filled: true,
                                      //         counterText: "",
                                      //         fillColor: ColorUtility.color202020,
                                      //         border: OutlineInputBorder(
                                      //           borderRadius:
                                      //               BorderRadius.circular(5.r),
                                      //           borderSide: const BorderSide(
                                      //             width: 1,
                                      //             color: ColorUtility.color202020,
                                      //           ),
                                      //         ),
                                      //         disabledBorder: OutlineInputBorder(
                                      //           borderRadius:
                                      //               BorderRadius.circular(5.r),
                                      //           borderSide: const BorderSide(
                                      //               width: 1,
                                      //               color:
                                      //                   ColorUtility.color202020),
                                      //         ),
                                      //         enabledBorder: OutlineInputBorder(
                                      //           borderRadius:
                                      //               BorderRadius.circular(5.r),
                                      //           borderSide: const BorderSide(
                                      //               width: 1,
                                      //               color:
                                      //                   ColorUtility.color202020),
                                      //         ),
                                      //         focusedBorder: OutlineInputBorder(
                                      //           borderRadius:
                                      //               BorderRadius.circular(5.r),
                                      //           borderSide: const BorderSide(
                                      //               width: 1,
                                      //               color: ColorUtility
                                      //                   .color202020 // focused color
                                      //               ),
                                      //         ),
                                      //         focusedErrorBorder:
                                      //             OutlineInputBorder(
                                      //           borderRadius:
                                      //               BorderRadius.circular(5.r),
                                      //           borderSide: const BorderSide(
                                      //             width: 1,
                                      //             color: ColorUtility.colorC80000,
                                      //           ),
                                      //         ),
                                      //         errorBorder: OutlineInputBorder(
                                      //           borderRadius:
                                      //               BorderRadius.circular(8.r),
                                      //           borderSide: BorderSide(
                                      //             width: 1,
                                      //             color: ColorUtility.colorC80000
                                      //                  .withValues(alpha:0.50),
                                      //           ),
                                      //         ),
                                      //       ),
                                      //       validator: (phone) {
                                      //         // Custom validation logic
                                      //         if (phone == null ||
                                      //             phone.number.isEmpty) {
                                      //           return 'Phone number is required';
                                      //         }
                                      //         return null; // If validation passes
                                      //       },
                                      //       initialCountryCode: 'IN',
                                      //       languageCode: "en",
                                      //       dropdownIcon: const Icon(
                                      //         Icons.keyboard_arrow_down_outlined,
                                      //         color: ColorUtility.colorFBF8FF,
                                      //       ),
                                      //       dropdownIconPosition:
                                      //           IconPosition.trailing,
                                      //       dropdownTextStyle: StyleUtility
                                      //           .ts14white400SoroFBF8FF
                                      //           .copyWith(
                                      //               fontSize: TextSizeUtility
                                      //                   .textSize16.sp),
                                      //       onCountryChanged: (country) {
                                      //         controller.phoneNumberController
                                      //             .clear();
                                      //       },
                                      //       onChanged: (PhoneNumber value) {
                                      //         AppLogger.logD(
                                      //             "Value number${value.completeNumber}");
                                      //         controller.countryCode =
                                      //             value.countryCode;
                                      //         // controller.phoneNumberController.clear();
                                      //         // controller.countryIsoCode = value.countryISOCode;
                                      //         AppLogger.logD(
                                      //             "country code is from input number ${controller.countryCode}");
                                      //         controller.update();
                                      //       },
                                      //       flagsButtonPadding:
                                      //           EdgeInsets.only(left: 5.h),
                                      //     ),
                                      //   )
                                    ]),
                                SizedBox(
                                  height: 150.h,
                                ),
                                CustomButton(
                                  buttonText: AppStrings.buttonContinue,
                                  isLoading: controller.isLoading,
                                  onTap: () {
                                    if (controller
                                            .phoneNumberController.text.length <
                                        6) {
                                      AppNotifier.showErrorSnackBar(
                                          message: AppStrings
                                              .toastPleaseFillRequiredField);
                                      CommonMethod.hideKeyBoard(Get.context!);
                                    } else {
                                      controller.phoneBtnClick();
                                      CommonMethod.hideKeyBoard(Get.context!);
                                    }
                                  },
                                ),
                                SizedBox(
                                  height: 20.h,
                                ),
                                CustomButton(
                                  buttonType: ButtonType.borderType,
                                  buttonText: AppStrings.buttonSkip,
                                  onTap: () {
                                    Get.toNamed(RouteName.signUpScreen,
                                        arguments: {"isMobileSkip": true});
                                  },
                                ),
                                SizedBox(
                                  height: 25.h,
                                ),
                              ])),
                        ]))))));
  }
}
