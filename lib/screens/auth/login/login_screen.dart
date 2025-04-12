// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/routes/app_routes.dart';
import 'package:step_app/routes/route_name.dart';
import 'package:step_app/utilities/app_strings.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/common_method.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/image_utility.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/utilities/text_size_utility.dart';
import 'package:step_app/widgets/buttons/custom_button.dart';
import 'package:step_app/widgets/dialogs.dart';
import 'package:step_app/widgets/no_data_found.dart';
import 'package:step_app/widgets/textfield/blacktextfield.dart';
import 'package:step_app/widgets/textfield/validations_field.dart';
import '../../../utilities/enum.dart';
import 'login_controller.dart';

class LoginScreen extends StatelessWidget {
  LoginScreen({super.key});

  final LoginController controller = Get.find();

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
            child: Stack(
              children: [
                SafeArea(
                    child: GetBuilder<LoginController>(
                      builder: (_) => SingleChildScrollView(
                        child: Form(
                          key: controller.formKey,
                          child: Column(
                            children: [
                              AppBar(
                                backgroundColor: Colors.transparent,
                                automaticallyImplyLeading: false,
                              ),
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
                                    SizedBox(
                                      height: 15.h,
                                    ),
                                    Padding(
                                      padding: EdgeInsets.symmetric(horizontal: 8.w),
                                      child: Text(
                                        "Transform Steps into\n Strength & Rewards",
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
                                      "Login",
                                      style: StyleUtility.ts24white600SoroFBF8FF,
                                    ),
                                    SizedBox(
                                      height: 5.h,
                                    ),
                                    SizedBox(
                                      height: 30.h,
                                    ),
                                    BlacktextField(
                                      title: "Email",
                                      controller: controller.emailController,
                                      hintText: AppStrings.hintEnterYourEmailAddress,
                                      validators: validateEmail,
                                      enabledBorderColor: ColorUtility.color202020,
                                      focusedBorderColor: ColorUtility.color202020,
                                      fillColor: ColorUtility.color202020,
                                      borderRadius: BorderRadius.circular(5.r),
                                    ),
                                    SizedBox(
                                      height: 15.h,
                                    ),
                                    BlacktextField(
                                      title: "Password",
                                      controller: controller.passwordController,
                                      validators: validaterequiredPass,
                                      hintText: AppStrings.hintAstrik,
                                      suffixImage: 'password',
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
                                    SizedBox(
                                      height: 20.h,
                                    ),
                                    Align(
                                      alignment: Alignment.topRight,
                                      child: TextButton(
                                          onPressed: () {
                                            Routes.forgotPasswordScreen();
                                          },
                                          style: TextButton.styleFrom(
                                              padding: const EdgeInsets.symmetric(
                                                  horizontal: 0),
                                              minimumSize: Size(50.w, 30.h),
                                              tapTargetSize:
                                              MaterialTapTargetSize.shrinkWrap,
                                              alignment: Alignment.centerLeft),
                                          child: Text(
                                            'Forgot Your Password?',
                                            style:
                                            StyleUtility.ts14white400Soro.copyWith(
                                              // color: ColorUtility.color5C65E1,
                                            ),
                                          )),
                                    ),
                                    SizedBox(
                                      height: 20.h,
                                    ),
                                    Obx(
                                          () => CustomButton(
                                        isLoading: controller.isLoading.value,
                                        buttonText: AppStrings.buttonLogin,
                                        height: 48.h,
                                        onTap: () async {
                                          CommonMethod.hideKeyBoard(Get.context!);
                                          if (controller.formKey.currentState!
                                              .validate()) {
                                            controller.loginBtnClick();
                                          }
                                        },
                                      ),
                                    ),
                                    deviceTypeIsIos()
                                        ? const SizedBox()
                                        : Column(
                                      children: [
                                        SizedBox(
                                          height: 16.h,
                                        ),
                                        Row(
                                          children: [
                                            Expanded(
                                                child: Container(
                                                  height: 1.h,
                                                  color: ColorUtility.colorD0D0D0
                                                      .withValues(alpha: 0.30),
                                                )),
                                            Padding(
                                              padding: EdgeInsets.symmetric(
                                                  horizontal: 16.w),
                                              child: Text(
                                                "Or",
                                                style: StyleUtility
                                                    .soraRegular999999TextStyle
                                                    .copyWith(
                                                    fontSize: TextSizeUtility
                                                        .textSize14.sp),
                                              ),
                                            ),
                                            Expanded(
                                                child: Container(
                                                  height: 1.h,
                                                  color: ColorUtility.colorD0D0D0
                                                      .withValues(alpha: 0.30),
                                                )),
                                          ],
                                        ),
                                        SizedBox(
                                          height: 16.h,
                                        ),
                                        CustomButton(
                                          buttonText:
                                          AppStrings.buttonConnectWallet,
                                          buttonType: ButtonType.borderType,
                                          onTap: () {
                                            controller
                                                .connectWalletAndroidBtnClick();
                                          },
                                        ),
                                      ],
                                    ),
                                    SizedBox(
                                      height: 15.h,
                                    ),
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        Text(
                                          "Don’t have an account? ",
                                          style: StyleUtility.ts14gery400Soro99999,
                                        ),
                                        InkWell(
                                          onTap: () {
                                            Get.offNamed(
                                              RouteName.signupEmailScreen,
                                            );
                                          },
                                          child: Text("Sign Up",
                                              style: StyleUtility.ts14gery400Soro99999
                                                  .copyWith(
                                                  color: ColorUtility.color56E3FF,
                                                  decoration:
                                                  TextDecoration.underline,
                                                  decorationColor:
                                                  ColorUtility.color56E3FF)),
                                        ),
                                      ],
                                    ),
                                    SizedBox(
                                      height: 20.h,
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    )),
                Obx(() => controller.isLoadingMeta.value
                    ? circleProgressIndCustomDialogBehv()
                    : Container())
              ],
            ),
          )),
    );
  }
}