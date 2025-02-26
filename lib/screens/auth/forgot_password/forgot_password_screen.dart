import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/networking/common_show_dialogs.dart';
import 'package:step_app/screens/auth/forgot_password/forgot_pass_controller.dart';
import 'package:step_app/utilities/app_strings.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/common_method.dart';
import 'package:step_app/utilities/image_utility.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/utilities/text_size_utility.dart';
import 'package:step_app/widgets/appbars/common_appbar.dart';
import 'package:step_app/widgets/buttons/custom_button.dart';
import 'package:step_app/widgets/textfield/blacktextfield.dart';
import 'package:step_app/widgets/textfield/validations_field.dart';

class ForgotPasswordScreen extends StatelessWidget {
  ForgotPasswordScreen({super.key});

  final ForgotPasswordController controller = Get.find();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        resizeToAvoidBottomInset: false,
        body: GestureDetector(
          onTap: () {
            CommonMethod.hideKeyBoard(context);
          },
          child: Container(
              decoration: commonDecorationImageBg(),
              child: SafeArea(
                  child: Column(
                children: [
                  onlyBackBtnappbar(),
                  Expanded(
                    child: SingleChildScrollView(
                        child: Form(
                            key: controller.formKey,
                            child: Column(children: [
                              Padding(
                                  padding:
                                      EdgeInsets.symmetric(horizontal: 16.w),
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
                                      height: 4.h,
                                    ),
                                    Padding(
                                      padding:
                                          EdgeInsets.symmetric(horizontal: 8.w),
                                      child: Text(
                                        "Step into a Healthier and Wealthier lifestyle with Stepmint!",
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

                                    SizedBox(height: 24.h),
                                    GestureDetector(
                                      onTap: () {
                                        showDialogForFreeSignup(
                                            "hello", "description is");
                                      },
                                      child: Text(
                                        "Forgot Password",
                                        style:
                                            StyleUtility.ts24white600SoroFBF8FF,
                                      ),
                                    ),
                                    SizedBox(
                                      height: 55.h,
                                    ),

                                    BlacktextField(
                                      controller: controller.emailController,
                                      validator: validateEmail,
                                      title: "Email Address",
                                      hintText:
                                          AppStrings.hintEnterYourEmailAddress,
                                      validators: validateEmail,
                                      enabledBorderColor:
                                          ColorUtility.color202020,
                                      focusedBorderColor:
                                          ColorUtility.color202020,
                                      fillColor: ColorUtility.color202020,
                                      borderRadius: BorderRadius.circular(5.r),
                                    ),

                                    // Spacer(),
                                  ])),
                            ]))),
                  ),
                  Padding(
                      padding: EdgeInsets.symmetric(
                          horizontal: 16.w, vertical: 20.h),
                      // Adjust the padding as needed
                      child: Obx(() => CustomButton(
                            isLoading: controller.isLoading.value,
                            // isLoading: true,
                            buttonText: AppStrings.buttonContinue,
                            onTap: () {
                              CommonMethod.hideKeyBoard(Get.context!);
                              if (controller.formKey.currentState!.validate()) {
                                controller.btnClick();
                                // Form is valid
                              }
                            },
                          ))),
                ],
              ))),
        ));
  }
}
