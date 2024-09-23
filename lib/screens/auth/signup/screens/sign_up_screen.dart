// ignore_for_file: avoid_print

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/routes/app_routes.dart';
import 'package:step_app/screens/auth/signup/controller/sign_up_controller_resigned.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/common_method.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/image_utility.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/utilities/text_size_utility.dart';
import 'package:step_app/widgets/appbars/common_appbar.dart';
import 'package:step_app/widgets/buttons/custom_button.dart';
import 'package:step_app/widgets/textfield/blacktextfield.dart';
import 'package:step_app/widgets/textfield/validations_field.dart';

class SignUpScreen extends StatelessWidget {
  const SignUpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Container(
      width: getWidth(),
      height: getHeight(),
      decoration: commonDecorationImageBg(),
      child: SafeArea(
        child: SingleChildScrollView(
            child: GetBuilder<SignUpController>(
          builder: (controller) => Form(
            key: controller.formKey,
            child: Column(
              children: [
                onlyBackBtnappbar(),
                Padding(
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
                      sizedboxheight(20.h),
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
                              hintText: "First Name",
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
                              hintText: "Last Name",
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
                        hintText: "*******",
                        suffixImage: 'password',
                        validators: validaterequiredPass,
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
                      BlacktextField(
                        controller: controller.confirmPasswordController,
                        title: "Confirm Password",
                        hintText: "*******",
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
                              text: 'Referral ID',
                              style: StyleUtility.ts14white400SoroFBF8FF
                                  .copyWith(
                                      fontSize: TextSizeUtility.textSize16.sp),
                              children: <TextSpan>[
                                TextSpan(
                                  text: ' (Optional)',
                                  style: StyleUtility.ts14white400SoroFBF8FF
                                      .copyWith(
                                          color: ColorUtility.color999999,
                                          fontSize:
                                              TextSizeUtility.textSize16.sp),
                                ),
                              ],
                            ),
                          ),
                          sizedboxheight(6.h),
                          BlacktextField(
                            controller: controller.referralController,
                            hintText: "Enter referral code",
                            enabledBorderColor: ColorUtility.color202020,
                            focusedBorderColor: ColorUtility.color202020,
                            fillColor: ColorUtility.color202020,
                            borderRadius: BorderRadius.circular(5.r),
                          ),
                        ],
                      ),
                      sizedboxheight(30.h),
                      RichText(
                        text: TextSpan(
                          text: 'Already have an account? ',
                          style: StyleUtility.ts14gery400Soro99999,
                          children: <TextSpan>[
                            TextSpan(
                                text: 'Login',
                                recognizer: TapGestureRecognizer()
                                  ..onTap = () {
                                    print('Tap Here onTap');
                                    Routes.loginScreen();
                                  },
                                style: const TextStyle(
                                    color: ColorUtility.color56E3FF,
                                    decoration: TextDecoration.underline,
                                    decorationColor: ColorUtility.color56E3FF)),
                          ],
                        ),
                      ),
                      sizedboxheight(15.h),
                      signupBtn(controller)
                    ],
                  ),
                ),
              ],
            ),
          ),
        )),
      ),
    ));
  }
}

Widget signupBtn(SignUpController controller) {
  return CustomButton(
    buttonText: "Continue",
    onTap: () {
      if (controller.formKey.currentState!.validate()) {
        CommonMethod.hideKeyBoard(Get.context!);
      } else {
        CommonMethod.hideKeyBoard(Get.context!);
      }
    },
  );
}
