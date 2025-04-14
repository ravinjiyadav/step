// ignore_for_file: deprecated_member_use

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/routes/route_name.dart';
import 'package:step_app/screens/auth/signup/controller/signup_email_controller.dart';
import 'package:step_app/utilities/app_strings.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/common_method.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/image_utility.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/utilities/text_size_utility.dart';
import 'package:step_app/widgets/buttons/custom_button.dart';
import 'package:step_app/widgets/dialogs.dart';
import 'package:step_app/widgets/textfield/blacktextfield.dart';
import 'package:step_app/widgets/textfield/validations_field.dart';

class SignupEmailScreen extends StatelessWidget {
  const SignupEmailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        bool exitApp = await onWillPopExistApp(context);
        return Future(() => exitApp);
      },
      child: Scaffold(
          body: Container(
              width: getWidth(),
              height: getHeight(),
              decoration: commonDecorationImageBg(),
              child: SafeArea(
                  child: GetBuilder<SignupEmailController>(
                      builder: (controller) => SingleChildScrollView(
                          child: Form(
                              key: controller.emailformKey,
                              child: Column(children: [
                                AppBar(
                                  backgroundColor: Colors.transparent,
                                  automaticallyImplyLeading: false,
                                ),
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
                                          "Transform Steps into\n Strength & Rewards",
                                          style: StyleUtility
                                              .soraRegularWhiteTextStyle
                                              .copyWith(
                                                  fontSize: TextSizeUtility
                                                      .textSize16.sp,
                                                  color: ColorUtility.colorFFFFF
                                                      .withValues(alpha: 0.70)),
                                          textAlign: TextAlign.center,
                                        ),
                                      ),
                                      SizedBox(
                                        height: 24.h,
                                      ),
                                      Text(
                                        "Email Verification",
                                        style:
                                            StyleUtility.ts24white600SoroFBF8FF,
                                      ),
                                      SizedBox(
                                        height: 5.h,
                                      ),
                                      Padding(
                                        padding: EdgeInsets.only(
                                            left: 24.w, right: 24.w),
                                        child: Text(
                                          "To complete your registration, please verify your email address.",
                                          textAlign: TextAlign.center,
                                          style: StyleUtility
                                              .ts16white400SoroFBF8FF
                                              .copyWith(
                                                  color:
                                                      ColorUtility.color646466),
                                        ),
                                      ),
                                      sizedboxheight(20.h),
                                      BlacktextField(
                                        controller: controller.emailController,
                                        validator: validateEmail,
                                        inputFormatter: [
                                          FilteringTextInputFormatter.deny(
                                              RegExp(r'\s')), // Denies spaces
                                        ],
                                        textInputType:
                                            TextInputType.emailAddress,
                                        title: "Email",
                                        hintText: AppStrings
                                            .hintEnterYourEmailAddress,
                                        validators: validateEmail,
                                        enabledBorderColor:
                                            ColorUtility.color202020,
                                        focusedBorderColor:
                                            ColorUtility.color202020,
                                        fillColor: ColorUtility.color202020,
                                        borderRadius:
                                            BorderRadius.circular(5.r),
                                      ),
                                      // Spacer(),
                                      sizedboxGetheight(0.27),
                                      Column(children: [
                                        Align(
                                          alignment: Alignment.bottomCenter,
                                          child: CustomButton(
                                            buttonText:
                                                AppStrings.buttonContinue,
                                            isLoading: controller.isLoading,
                                            onTap: () {
                                              if (controller
                                                  .emailformKey.currentState!
                                                  .validate()) {
                                                CommonMethod.hideKeyBoard(
                                                    Get.context!);
                                                controller
                                                    .signupEmailBtnClick();
                                              } else {
                                                CommonMethod.hideKeyBoard(
                                                    Get.context!);
                                              }
                                            },
                                          ),
                                        ),
                                        SizedBox(
                                          height: 15.h,
                                        ),
                                        RichText(
                                          text: TextSpan(
                                            text: 'Already have an account? ',
                                            style: StyleUtility
                                                .ts14gery400Soro99999,
                                            children: <TextSpan>[
                                              TextSpan(
                                                  text: 'Login',
                                                  recognizer:
                                                      TapGestureRecognizer()
                                                        ..onTap = () {
                                                          Get.offNamed(
                                                            RouteName
                                                                .loginScreen,
                                                          );
                                                        },
                                                  style: const TextStyle(
                                                      color: ColorUtility
                                                          .color56E3FF,
                                                      decoration: TextDecoration
                                                          .underline,
                                                      decorationColor:
                                                          ColorUtility
                                                              .color56E3FF)),
                                            ],
                                          ),
                                        ),
                                        SizedBox(
                                          height: 15.h,
                                        ),
                                      ]),
                                    ])),
                              ]))))))),
    );
  }
}
