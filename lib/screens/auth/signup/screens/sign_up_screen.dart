// ignore_for_file: unrelated_type_equality_checks

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/logger/app_logger.dart';
import 'package:step_app/routes/app_routes.dart';
import 'package:step_app/screens/auth/signup/controller/sign_up_controller.dart';
import 'package:step_app/screens/drawer_menu/edit_profile/country_state_city/country_state_city_screen.dart';
import 'package:step_app/utilities/app_notifier.dart';
import 'package:step_app/utilities/app_strings.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/common_alert_dialog.dart';
import 'package:step_app/utilities/common_method.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/image_utility.dart';
import 'package:step_app/utilities/pop_up/show_pop_common.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/utilities/text_size_utility.dart';
import 'package:step_app/widgets/appbars/common_appbar.dart';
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
    controller.getUserCountryList();
    bool isMobileSkip = Get.arguments?["isMobileSkip"] ?? false;
    AppLogger.logD("isMobileSkip $isMobileSkip");
  }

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
                            SizedBox(height: 5.h),
                            Padding(
                              padding: EdgeInsets.symmetric(horizontal: 8.w),
                              child: Text(
                                "Transform Steps into\nStrength & Rewards",
                                style: StyleUtility.soraRegularWhiteTextStyle
                                    .copyWith(
                                      fontSize: TextSizeUtility.textSize16.sp,
                                      color: ColorUtility.colorFFFFF.withValues(
                                        alpha: 0.70,
                                      ),
                                    ),
                                textAlign: TextAlign.center,
                              ),
                            ),
                            SizedBox(height: 24.h),
                            Text(
                              "Create an account",
                              style: StyleUtility.ts24white600SoroFBF8FF,
                            ),
                            SizedBox(height: 25.h),
                            BlacktextField(
                              controller: controller.firstNameController,
                              title: "First Name",
                              hintText: AppStrings.hintFirstname,
                              validators: validateFirstName,
                              inputFormatter: [
                                FilteringTextInputFormatter.deny(RegExp(r'\s')),
                              ],
                            ),
                            sizedboxheight(12.h),
                            BlacktextField(
                              controller: controller.lastNameController,
                              title: "Last Name",
                              validators: validateLastName,
                              inputFormatter: [
                                FilteringTextInputFormatter.deny(RegExp(r'\s')),
                              ],
                              hintText: AppStrings.hintLastName,
                            ),
                            sizedboxheight(12.h),
                            BlacktextField(
                              title: "Password",
                              hintText: AppStrings.hintAstrik,
                              suffixImage: 'password',
                              validators: validatePassword,
                              controller: controller.passwordController,
                              passwordObscure: controller.obscureTextPass,
                              onTapObscure: () {
                                controller.obscureTextPass =
                                    !controller.obscureTextPass;
                                controller.update();
                              },
                            ),
                            sizedboxheight(5.h),
                            Text(
                              "The password should contain 1 Special character, 1 Uppercase Letter, at least 8 characters, at least 1 number",
                              style: StyleUtility.soraRegular2F3034TextStyle
                                  .copyWith(
                                    color: ColorUtility.colorE8E8E8.withValues(
                                      alpha: 0.9,
                                    ),
                                  ),
                            ),
                            sizedboxheight(12.h),
                            BlacktextField(
                              controller: controller.confirmPasswordController,
                              title: "Confirm Password",
                              hintText: AppStrings.hintAstrik,
                              suffixImage: 'password',
                              validators: (val) {
                                return validateCnfPassword(
                                  controller.passwordController.text,
                                  controller.confirmPasswordController.text,
                                );
                              },
                              passwordObscure:
                                  controller.obscureTextConfirmPass,
                              onTapObscure: () {
                                controller.obscureTextConfirmPass =
                                    !controller.obscureTextConfirmPass;
                                controller.update();
                              },
                            ),
                            sizedboxheight(12.h),
                            // CountryStateCityScreen(isEditProfile: false,),
                            Obx(
                              () => BlacktextField(
                                readonly: true,
                                key: controller.countryGlobalKey,
                                isEnable: false,
                                title: "Country",
                                validators: validateCountry,
                                onTapTextField: () async {
                                  final selected =
                                      await showCommonDialogForCountryStateCity(
                                        context: Get.context!,
                                        key: controller.countryGlobalKey,
                                        items: controller.countryList,
                                        isFlag: true,
                                   
                                      );

                                  if (selected != null) {
                                    controller.selectCountryId.value =
                                        selected.id ?? 0;
                                    controller.countryEmoji.value =
                                        selected.emoji ?? '';
                                    controller.countryController.text =
                                        selected.name ?? '';
                                    controller.stateList.value = [];
                                     controller.cityList.value = [];
                                    controller.getStateListApi(selected.id);
                                    controller.stateController.clear();
                                    controller.cityController.clear();
                                  }
                                },
                                controller: controller.countryController,
                                hintText: "Select Country",
                                suffixIconSow: true,
                                suffixIcon: Icons.arrow_drop_down,
                                suffixIconColor: Colors.white,
                                prefixIcon:
                                    controller.selectCountryId.value != 0
                                    ? Padding(
                                        padding: EdgeInsets.symmetric(
                                          horizontal: 1.w,
                                        ),
                                        child: Text(
                                          controller.countryEmoji.value,
                                          style: StyleUtility
                                              .soraBoldFBF8FFTextStyle
                                              .copyWith(fontSize: 18.w),
                                        ),
                                      )
                                    : null,
                              ),
                            ),

                            SizedBox(height: 17.h),

                            // State Selection
                            BlacktextField(
                              readonly: true,
                              key: controller.stateGlobalKey,
                              isEnable: false,
                              title: "State",
                              validators: validateState,
                              onTapTextField: () async {
                                if (controller.selectCountryId.value == 0) {
                                  AppNotifier.showErrorSnackBar(
                                    message: "Please select country first.",
                                  );
                                  return;
                                } else {
                                  if (controller.stateList.isEmpty) {
                                    AppNotifier.showInfoSnackBar(
                                      message: "Please wait state is loading..",
                                    );
                                  } else {
                                    final selected =
                                        await showCommonDialogForCountryStateCity(
                                          context: Get.context!,
                                          key: controller.stateGlobalKey,
                                          items: controller.stateList,
                                        
                                        );
                                    if (selected != null) {
                                      controller.selectStateId.value =
                                          selected.id ?? 0;
                                      controller.stateController.text =
                                          selected.name ?? '';
                                      controller.cityList.value = [];
                                      controller.getCityListApi(selected.id);
                                      controller.cityController.clear();
                                    }
                                  }
                                }
                              },
                              controller: controller.stateController,
                              hintText: "Select State",
                              suffixIconSow: true,
                              suffixIcon: Icons.arrow_drop_down,
                              suffixIconColor: Colors.white,
                            ),

                            SizedBox(height: 17.h),

                            // City Selection
                            BlacktextField(
                              readonly: true,
                              key: controller.cityGlobalKey,
                              isEnable: false,
                              title: "City",
                              validators: validateCity,
                              onTapTextField: () async {
                                if (controller.selectStateId.value == 0) {
                                  AppNotifier.showErrorSnackBar(
                                    message: "Please select state first.",
                                  );
                                  return;
                                } else {
                                  if (controller.cityList.isEmpty) {
                                    AppNotifier.showInfoSnackBar(
                                      message: "Please wait city is loading..",
                                    );
                                  } else {
                                    final selected =
                                        await showCommonDialogForCountryStateCity(
                                          context: Get.context!,
                                          key: controller.cityGlobalKey,
                                          items: controller.cityList,
                                      
                                        );
                                    if (selected != null) {
                                      controller.selectCityId.value =
                                          selected.id ?? 0;
                                      controller.cityController.text =
                                          selected.name ?? '';
                                      AppLogger.logD("cityID ${selected.id}");
                                    }
                                  }
                                }
                              },
                              controller: controller.cityController,
                              hintText: "Select City",
                              suffixIconSow: true,
                              suffixIcon: Icons.arrow_drop_down,
                              suffixIconColor: Colors.white,
                            ),
                            sizedboxheight(12.h),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                BlacktextField(
                                  title: 'Referral ID (Optional)',
                                  controller: controller.referralController,
                                  hintText: AppStrings.hintEnterReferralCode,
                                  isAstricShow: false,
                                ),
                                sizedboxheight(6.h),
                              ],
                            ),
                            sizedboxheight(10.h),
                            Row(
                              children: [
                                Container(
                                  height: 40.h,
                                  alignment: Alignment.topLeft,
                                  child: checkboxCustom(
                                    controller.termCondCheckBox,
                                  ),
                                ),
                                Expanded(
                                  child: RichText(
                                    textAlign: TextAlign.center,
                                    text: TextSpan(
                                      text:
                                          "By signing up, I agree to StepMint ",
                                      style: StyleUtility
                                          .soraRegularWhiteTextStyle
                                          .copyWith(
                                            fontSize:
                                                TextSizeUtility.textSize13.sp,
                                          ),
                                      children: <TextSpan>[
                                        TextSpan(
                                          text: "Terms & Conditions",
                                          style: StyleUtility
                                              .soraRegularWhiteTextStyle
                                              .copyWith(
                                                fontSize: TextSizeUtility
                                                    .textSize13
                                                    .sp,
                                                decoration:
                                                    TextDecoration.underline,
                                                color: ColorUtility.color5C65E1,
                                                decorationColor:
                                                    ColorUtility.color5C65E1,
                                              ),
                                          recognizer: TapGestureRecognizer()
                                            ..onTap = () {
                                              Routes.termConditionSignupWebViewScreen();
                                            },
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                sizedboxWidth(25.w),
                              ],
                            ),
                            sizedboxheight(25.h),
                            signupBtn(controller, formKey),
                            SizedBox(height: 35.h),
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
      ),
    );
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
                .toastPleaseCheckTermsConditionsAndPrivacyPolicyBeforeMovingFurther,
          );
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
  return showPopUp ?? false;
}
