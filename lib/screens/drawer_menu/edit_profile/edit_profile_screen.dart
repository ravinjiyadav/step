// ignore_for_file: avoid_print
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/logger/app_logger.dart';
import 'package:step_app/screens/drawer_menu/edit_profile/country_state_city/country_state_city_controller.dart';
import 'package:step_app/screens/drawer_menu/edit_profile/country_state_city/country_state_city_screen.dart';
import 'package:step_app/screens/drawer_menu/edit_profile/edit_profile_controller.dart';
import 'package:step_app/screens/drawer_menu/edit_profile/edit_profile_widget.dart';
import 'package:step_app/screens/drawer_menu/edit_profile/user_health_profile_header.dart';
import 'package:step_app/utilities/app_notifier.dart';
import 'package:step_app/utilities/app_strings.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/common_method.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/utilities/text_size_utility.dart';
import 'package:step_app/widgets/appbars/common_appbar.dart';
import 'package:step_app/widgets/buttons/custom_button.dart';
import 'package:step_app/widgets/no_data_found.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final EditProfileController controller = Get.find();
  final CountryStateCityController countryStateCityController = Get.put(
    CountryStateCityController(),
  );

  @override
  void initState() {
    super.initState();
    controller.getUserProfileDataApi();
    countryStateCityController.getUserCountryList();
    AppLogger.logD("Image path is ${controller.selectImagePath.value}");
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        removeFocusTwo();
      },
      child: Scaffold(
        appBar: appbarOnlyTitleCenter(
          "Edit Profile",
          centerTitle: false,
          isBackBtnShow: true,
        ),
        body: Column(
          children: [
            Expanded(
              child: Stack(
                children: [
                  Obx(
                    () => controller.isLoadingPage.value
                        ? Center(child: circleProgressIndCustom())
                        : SafeArea(
                            child: SingleChildScrollView(
                              child: Form(
                                key: controller.formKey,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    profileContainer(controller),
                                    PersonalAndFitnessInfo(
                                      controller: controller,
                                    ),
                                    Form(
                                      key: controller.profileformKey,
                                      child: Container(
                                        width: getWidth(),
                                        padding: EdgeInsets.symmetric(
                                          horizontal: 16.w,
                                          vertical: 16.h,
                                        ),
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(
                                            16.r,
                                          ),
                                        ),
                                        child: Column(
                                          children: [
                                            sizedboxheight(5.h),
                                            Row(
                                              children: [
                                                Expanded(
                                                  child:
                                                      firstNameTextFieldEditProfile(
                                                        controller,
                                                      ),
                                                ),
                                                sizedboxWidth(17.h),
                                                Expanded(
                                                  child:
                                                      lastNameTextFieldEditProfile(
                                                        controller,
                                                      ),
                                                ),
                                              ],
                                            ),

                                            sizedboxheight(17.h),
                                            countryNameField(controller),
                                            sizedboxheight(17.h),
                                            CountryStateCityScreen(),
                                            Form(
                                              key: controller.emailFormKey,
                                              child: emailTextFieldEditProfile(
                                                controller,
                                              ),
                                            ),
                                            sizedboxheight(15.h),
                                            controller
                                                    .userProfileData
                                                    .value
                                                    .isEmailVerify
                                                ? SizedBox()
                                                : Padding(
                                                    padding: EdgeInsets.only(
                                                      bottom: 10.h,
                                                    ),
                                                    child: Container(
                                                      alignment:
                                                          Alignment.centerRight,
                                                      child: Container(
                                                        height: 44.h,
                                                        decoration: BoxDecoration(
                                                          gradient: const LinearGradient(
                                                            colors: ColorUtility
                                                                .blueGradientColor,
                                                          ),
                                                          borderRadius:
                                                              BorderRadius.circular(
                                                                8,
                                                              ),
                                                        ),
                                                        child: MaterialButton(
                                                          onPressed: () {
                                                            controller
                                                                .getOtpBtnClick();
                                                          },
                                                          child: Padding(
                                                            padding:
                                                                EdgeInsets.symmetric(
                                                                  horizontal:
                                                                      10.w,
                                                                ),
                                                            child: Text(
                                                              "Get OTP",
                                                              maxLines: 1,
                                                              style: StyleUtility
                                                                  .soraRegularWhiteTextStyle
                                                                  .copyWith(
                                                                    fontSize:
                                                                        TextSizeUtility
                                                                            .textSize14
                                                                            .sp,
                                                                  ),
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  ),

                                            // controller.userProfileData.value
                                            //         .mobileNumber.isEmpty
                                            //     ?

                                            // Container()
                                            //  :
                                            Form(
                                              key: controller.mobileFormKey,
                                              child:
                                                  mobileNumberTextFieldEditProfile(
                                                    controller,
                                                  ),
                                            ),
                                            controller
                                                    .userProfileData
                                                    .value
                                                    .isPhoneVerify
                                                ? SizedBox()
                                                : Column(
                                                    children: [
                                                      sizedboxheight(10),
                                                      Container(
                                                        alignment: Alignment
                                                            .centerRight,
                                                        child: Container(
                                                          height: 44.h,
                                                          decoration: BoxDecoration(
                                                            gradient: const LinearGradient(
                                                              colors: ColorUtility
                                                                  .blueGradientColor,
                                                            ),
                                                            borderRadius:
                                                                BorderRadius.circular(
                                                                  8,
                                                                ),
                                                          ),
                                                          child: MaterialButton(
                                                            onPressed: () {
                                                              if (controller
                                                                      .mobileNumber
                                                                      .text
                                                                      .length <
                                                                  6) {
                                                                AppNotifier.showErrorSnackBar(
                                                                  message:
                                                                      AppStrings
                                                                          .toastPleaseEnterWhatsappNumber,
                                                                );
                                                                CommonMethod.hideKeyBoard(
                                                                  Get.context!,
                                                                );
                                                              } else {
                                                                controller
                                                                    .getOtpPhoneNoBtnClick();
                                                                CommonMethod.hideKeyBoard(
                                                                  Get.context!,
                                                                );
                                                              }
                                                            },
                                                            child: Padding(
                                                              padding:
                                                                  EdgeInsets.symmetric(
                                                                    horizontal:
                                                                        10.w,
                                                                  ),
                                                              child: Text(
                                                                "Get OTP",
                                                                maxLines: 1,
                                                                style: StyleUtility
                                                                    .soraRegularWhiteTextStyle
                                                                    .copyWith(
                                                                      fontSize: TextSizeUtility
                                                                          .textSize14
                                                                          .sp,
                                                                    ),
                                                              ),
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                    ],
                                                  ),

                                            sizedboxheight(10),
                                            controller
                                                    .userProfileData
                                                    .value
                                                    .referredBy
                                                    .isEmpty
                                                ? Container()
                                                : referralNumberField(
                                                    controller,
                                                  ),
                                          ],
                                        ),
                                      ),
                                    ),
                                    sizedboxheight(16),
                                    Obx(
                                      () => Padding(
                                        padding: EdgeInsets.symmetric(
                                          horizontal: 16.w,
                                        ),
                                        child: CustomButton(
                                          isLoading:
                                              controller.isProfileLoading.value,
                                          buttonText: AppStrings.buttonUpdate,
                                          onTap: () {
                                            if (!controller
                                                .formKey
                                                .currentState!
                                                .validate()) {
                                              return;
                                            }
                                            controller.updateBtnClick();
                                          },
                                        ),
                                      ),
                                    ),
                                    sizedboxheight(16),
                                  ],
                                ),
                              ),
                            ),
                          ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    super.dispose();
    controller.selectImagePath.value = "";
  }
}
