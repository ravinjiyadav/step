// ignore_for_file: avoid_print, unrelated_type_equality_checks, unused_import
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/logger/app_logger.dart';
import 'package:step_app/routes/app_routes.dart';
import 'package:step_app/screens/auth/signup/controller/sign_up_controller.dart';
import 'package:step_app/utilities/app_notifier.dart';
import 'package:step_app/utilities/app_strings.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/common_alert_dialog.dart';
import 'package:step_app/utilities/common_method.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/image_utility.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/utilities/text_size_utility.dart';
import 'package:step_app/widgets/appbars/common_appbar.dart';
import 'package:step_app/widgets/buttons/button.dart';
import 'package:step_app/widgets/buttons/custom_button.dart';
import 'package:step_app/widgets/checkbox.dart';
import 'package:step_app/widgets/textfield/blacktextfield.dart';
import 'package:step_app/widgets/textfield/validations_field.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final SignUpController controller = Get.find();
  final formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();

    bool isMobileSkip = Get.arguments?["isMobileSkip"] ?? false;

    AppLogger.logD("isMobileSkip $isMobileSkip");
  }

  // String? code;
  @override
  Widget build(BuildContext context) {
    AppLogger.logD("Signup Called");
    return Scaffold(
        body: Container(
      width: getWidth(),
      height: getHeight(),
      decoration: commonDecorationImageBg(),
      child: SafeArea(
        child: GetBuilder<SignUpController>(
          key: UniqueKey(),
          builder: (_) => Form(
            key: formKey,
            child: Column(
              children: [
                onlyBackBtnappbar(),
                Expanded(
                  child: SingleChildScrollView(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16.0),
                      child: Column(
                        children: [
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
                            padding: EdgeInsets.symmetric(horizontal: 8.w),
                            child: Text(
                              "Transform Steps into\nStrength & Rewards",
                              style: StyleUtility.soraRegularWhiteTextStyle
                                  .copyWith(
                                      fontSize: TextSizeUtility.textSize16.sp,
                                      color: ColorUtility.colorFFFFF
                                          .withValues(alpha: 0.70)),
                              textAlign: TextAlign.center,
                            ),
                          ),
                          SizedBox(
                            height: 24.h,
                          ),
                          Text(
                            "Create an account",
                            style: StyleUtility.ts24white600SoroFBF8FF,
                          ),
                          SizedBox(
                            height: 25.h,
                          ),
                          Row(
                            children: [
                              Expanded(
                                child: BlacktextField(
                                  controller: controller.firstNameController,
                                  title: "First Name",
                                  hintText: AppStrings.hintFirstname,
                                  validators: validateFirstName,
                                  enabledBorderColor: ColorUtility.color202020,
                                  focusedBorderColor: ColorUtility.color202020,
                                  fillColor: ColorUtility.color202020,
                                  borderRadius: BorderRadius.circular(5.r),
                                ),
                              ),
                              sizedboxWidth(15.w),
                              Expanded(
                                child: BlacktextField(
                                  controller: controller.lastNameController,
                                  title: "Last Name",
                                  validators: validateLastName,
                                  hintText: AppStrings.hintLastName,
                                  enabledBorderColor: ColorUtility.color202020,
                                  focusedBorderColor: ColorUtility.color202020,
                                  fillColor: ColorUtility.color202020,
                                  borderRadius: BorderRadius.circular(5.r),
                                ),
                              ),
                            ],
                          ),
                          sizedboxheight(5.h),
                          BlacktextField(
                            title: "Password",
                            hintText: AppStrings.hintAstrik,
                            suffixImage: 'password',
                            validators: validatePassword,
                            controller: controller.passwordController,
                            enabledBorderColor: ColorUtility.color202020,
                            focusedBorderColor: ColorUtility.color202020,
                            fillColor: ColorUtility.color202020,
                            passwordObscure: controller.obscureTextPass,
                            onTapObscure: () {
                              controller.obscureTextPass =
                                  !controller.obscureTextPass;
                              controller.update();
                            },
                            borderRadius: BorderRadius.circular(5.r),
                          ),
                          sizedboxheight(5.h),
                          Text(
                            "The password should contain 1 Special character, 1 Uppercase Letter, at least 8 characters, at least 1 number",
                            style: StyleUtility.soraRegular2F3034TextStyle
                                .copyWith(
                                    color: ColorUtility.colorE8E8E8
                                        .withValues(alpha: 0.7)),
                          ),
                          sizedboxheight(10.h),

                          BlacktextField(
                            controller: controller.confirmPasswordController,
                            title: "Confirm Password",
                            hintText: AppStrings.hintAstrik,
                            suffixImage: 'password',
                            validators: (val) {
                              return validateCnfPassword(
                                  controller.passwordController.text,
                                  controller.confirmPasswordController.text);
                            },
                            enabledBorderColor: ColorUtility.color202020,
                            focusedBorderColor: ColorUtility.color202020,
                            fillColor: ColorUtility.color202020,
                            passwordObscure: controller.obscureTextConfirmPass,
                            onTapObscure: () {
                              controller.obscureTextConfirmPass =
                                  !controller.obscureTextConfirmPass;
                              controller.update();
                            },
                            borderRadius: BorderRadius.circular(5.r),
                          ),
                          sizedboxheight(5.h),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              RichText(
                                text: TextSpan(
                                  text: 'Referral Code',
                                  style: StyleUtility.ts14white400SoroFBF8FF
                                      .copyWith(
                                          fontSize:
                                              TextSizeUtility.textSize16.sp),
                                  children: <TextSpan>[
                                    TextSpan(
                                      text: ' (Optional)',
                                      style: StyleUtility.ts14white400SoroFBF8FF
                                          .copyWith(
                                              color: ColorUtility.color999999,
                                              fontSize: TextSizeUtility
                                                  .textSize16.sp),
                                    ),
                                  ],
                                ),
                              ),
                              sizedboxheight(6.h),
                              BlacktextField(
                                controller: controller.referralController,
                                hintText: AppStrings.hintEnterReferralCode,
                                enabledBorderColor: ColorUtility.color202020,
                                focusedBorderColor: ColorUtility.color202020,
                                fillColor: ColorUtility.color202020,
                                borderRadius: BorderRadius.circular(5.r),
                              ),
                              sizedboxheight(6.h),
                            ],
                          ),
                          sizedboxheight(10.h),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              checkboxCustom(controller.termCondCheckBox),
                              Expanded(
                                child: RichText(
                                  textAlign: TextAlign.center,
                                  text: TextSpan(
                                    text: "By signing up, I agree to StepMint ",
                                    style: StyleUtility
                                        .soraRegularWhiteTextStyle
                                        .copyWith(
                                      fontSize: TextSizeUtility.textSize13.sp,
                                    ),
                                    children: <TextSpan>[
                                      TextSpan(
                                        text: "Terms & Conditions",
                                        style: StyleUtility
                                            .soraRegularWhiteTextStyle
                                            .copyWith(
                                          fontSize:
                                              TextSizeUtility.textSize13.sp,
                                          decoration: TextDecoration.underline,
                                          color: ColorUtility.color5C65E1,
                                          decorationColor:
                                              ColorUtility.color5C65E1,
                                        ),
                                        recognizer: TapGestureRecognizer()
                                          ..onTap = () {
                                            Routes
                                                .termConditionSignupWebViewScreen();
                                          },
                                      ),
                                      // TextSpan(
                                      //   text: " and ",
                                      //   style: StyleUtility
                                      //       .soraRegularWhiteTextStyle
                                      //       .copyWith(
                                      //     fontSize: TextSizeUtility.textSize13.sp,
                                      //   ),
                                      // ),
                                      // TextSpan(
                                      //   text: "Privacy Policy",
                                      //   style: StyleUtility
                                      //       .soraRegularWhiteTextStyle
                                      //       .copyWith(
                                      //     fontSize: TextSizeUtility.textSize13.sp,
                                      //     decoration: TextDecoration.underline,
                                      //     color: ColorUtility.color5C65E1,
                                      //     decorationColor: ColorUtility.color5C65E1,
                                      //   ),
                                      //   recognizer: TapGestureRecognizer()
                                      //     ..onTap = () {
                                      //       // Single tapped.
                                      //       Routes.privacyPolicyWebViewScreen();
                                      //     },
                                      // ),
                                    ],
                                  ),
                                ),
                              ),
                              sizedboxWidth(25.w)
                            ],
                          ),
                          // RichText(
                          //   text: TextSpan(
                          //     text: 'Already have an account? ',
                          //     style: StyleUtility.ts14gery400Soro99999,
                          //     children: <TextSpan>[
                          //       TextSpan(
                          //           text: 'Login',
                          //           recognizer: TapGestureRecognizer()
                          //             ..onTap = () {
                          //               print('Tap Here onTap');
                          //               Routes.loginScreen();
                          //             },
                          //           style: const TextStyle(
                          //               color: ColorUtility.color56E3FF,
                          //               decoration: TextDecoration.underline,
                          //               decorationColor: ColorUtility.color56E3FF)),
                          //     ],
                          //   ),
                          // ),
                          sizedboxheight(25.h),
                          signupBtn(controller, formKey),

                          SizedBox(
                            height: 35.h,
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
    ));
  }
}

Widget signupBtn(SignUpController controller, formKey) {
  return CustomButton(
    buttonText: AppStrings.buttonContinue,
    isLoading: controller.isLoading,
    onTap: () {
      if (formKey.currentState!.validate()) {
        if (controller.termCondCheckBox == false) {
          AppNotifier.showErrorSnackBar(
              message: AppStrings
                  .toastPleaseCheckTermsConditionsAndPrivacyPolicyBeforeMovingFurther);
          // showToast(
          //     "Please check terms & conditions and Privacy Policy before moving further.");
        } else if (controller.referralController.text.isEmpty) {
          showDialogForWithoutReferral(controller);
        } else if (controller.referralController.text.isNotEmpty) {
          controller.signupBtnClick();
        }
        CommonMethod.hideKeyBoard(Get.context!);
      } else {
        CommonMethod.hideKeyBoard(Get.context!);
      }
    },
  );
}

Future<bool> showDialogForWithoutReferral(SignUpController controller) async {
  final showPopUp = await CommonAlertDialog.showDialogCommonWithBoolValue(
    "Are you sure you want to register without a referral code?",
    AppStrings.buttonYes,
    AppStrings.buttonNo,
    () {
      Navigator.of(Get.context!).pop(true);
      controller.signupBtnClick();
    },
  );
  //  showDialog(
  //   context: Get.context!,
  //   builder: (BuildContext context) {
  //     return AlertDialog(
  //       backgroundColor: ColorUtility.bgColor,
  //       titlePadding: EdgeInsets.all(22.h).copyWith(bottom: 5.h),
  //       contentPadding: EdgeInsets.all(16.h),
  //       shape: RoundedRectangleBorder(borderRadius: borderRadiuscircular(8.r)),
  //       content: SizedBox(
  //         width: double.infinity,
  //         child: Row(
  //           crossAxisAlignment: CrossAxisAlignment.start,
  //           mainAxisAlignment: MainAxisAlignment.start,
  //           children: [
  //             Expanded(
  //               child: Text(
  //                   "Are you sure you want to register without a referral code?",
  //                   textAlign: TextAlign.center,
  //                   style: StyleUtility.ts14white400Soro),
  //             ),
  //           ],
  //         ),
  //       ),
  //       actionsAlignment: MainAxisAlignment.center,
  //       actions: <Widget>[
  //         Button(
  //           onPressed: () {
  //             Navigator.of(context).pop(true);
  //             controller.signupBtnClick();
  //           },
  //           buttonName: AppStrings.buttonProceed,
  //           btnWidth: getWidth(0.23),
  //           btnHeight: getHeight(0.045),
  //           btnfontsize: 12.sp,
  //           borderRadius: borderRadiuscircular(3.r),
  //         ),
  //         sizedboxWidth(10),
  //         Button(
  //           onPressed: () {
  //             Navigator.of(context).pop(false);
  //           },
  //           buttonName: AppStrings.buttonCancel,
  //           btnWidth: getWidth(0.23),
  //           btnHeight: getHeight(0.045),
  //           btnfontsize: 12.sp,
  //           borderRadius: borderRadiuscircular(3.r),
  //         ),
  //       ],
  //     );
  //   },
  // );

  return showPopUp ?? false;
}
