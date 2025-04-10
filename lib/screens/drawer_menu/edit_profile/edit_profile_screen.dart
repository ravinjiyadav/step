// ignore_for_file: avoid_print
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/logger/app_logger.dart';
import 'package:step_app/screens/drawer_menu/edit_profile/edit_profile_controller.dart';
import 'package:step_app/screens/drawer_menu/edit_profile/edit_profile_widget.dart';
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
import 'package:step_app/widgets/no_data_found.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final EditProfileController controller = Get.find();

  @override
  void initState() {
    super.initState();
    controller.getUserProfileDataApi();
    AppLogger.logD("Image path is ${controller.selectImagePath.value}");
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
        onTap: () {
          removeFocusTwo();
        },
        child: Scaffold(
            backgroundColor: ColorUtility.bgColor,
            appBar: appbarOnlyTitleCenter("Edit Profile",
                centerTitle: false, isBackBtnShow: true),
            body: Column(children: [
              Expanded(
                  child: Stack(children: [
                Positioned(
                  child: SizedBox(
                    height: 198.h,
                    child: Image.asset(ImageUtility.maskWithSprinkleImg),
                    // Image.asset(ImageUtility.dashboardFooterGif),
                  ),
                ),
                Obx(() => controller.isLoadingPage.value
                    ? Center(
                        child: circleProgressIndCustom(),
                      )
                    : SafeArea(
                        child: SingleChildScrollView(
                            child: Padding(
                                padding: EdgeInsets.symmetric(horizontal: 14.w),
                                child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      profileContainer(controller),
                                      sizedboxheight(16),
                                      Form(
                                        key: controller.profileformKey,
                                        child: Container(
                                          width: getWidth(),
                                          padding: EdgeInsets.symmetric(
                                              horizontal: 16.w, vertical: 16.h),
                                          decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(16.r),
                                            // image: decorationAssetImage(
                                            //     ImageUtility.signupBg)
                                          ),
                                          child: Column(
                                            children: [
                                              sizedboxheight(5),
                                              firstNameTextFieldEditProfile(
                                                  controller),
                                              sizedboxheight(10),
                                              lastNameTextFieldEditProfile(
                                                  controller),
                                              sizedboxheight(10),
                                              countryNameField(controller),
                                              sizedboxheight(10),
                                              Form(
                                                  key: controller.emailFormKey,
                                                  child:
                                                      emailTextFieldEditProfile(
                                                          controller)),
                                              sizedboxheight(10),

                                              // Obx(() => noteTextWidget(
                                              //     'Note',
                                              //     controller.userProfileData.value
                                              //             .editEmailEnable
                                              //         ? 'You have one chance to change or correct your email id.'
                                              //         : "You Can not change your email id.")),

                                              controller.userProfileData.value
                                                      .isEmailVerify
                                                  ? SizedBox()
                                                  : Padding(
                                                      padding: EdgeInsets.only(
                                                          bottom: 10.h),
                                                      child: Container(
                                                        alignment: Alignment
                                                            .centerRight,
                                                        child: Container(
                                                            height: 44.h,
                                                            decoration:
                                                                BoxDecoration(
                                                              gradient: const LinearGradient(
                                                                  colors: ColorUtility
                                                                      .blueGradientColor),
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          8),
                                                            ),
                                                            child:
                                                                MaterialButton(
                                                              onPressed: () {
                                                                controller
                                                                    .getOtpBtnClick();
                                                              },
                                                              child: Padding(
                                                                padding: EdgeInsets
                                                                    .symmetric(
                                                                        horizontal:
                                                                            10.w),
                                                                child: Text(
                                                                  "Get OTP",
                                                                  maxLines: 1,
                                                                  style: StyleUtility
                                                                      .soraRegularWhiteTextStyle
                                                                      .copyWith(
                                                                          fontSize: TextSizeUtility
                                                                              .textSize14
                                                                              .sp),
                                                                ),
                                                              ),
                                                            )),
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
                                                        controller),
                                              ),
                                              controller.userProfileData.value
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
                                                              decoration:
                                                                  BoxDecoration(
                                                                gradient: const LinearGradient(
                                                                    colors: ColorUtility
                                                                        .blueGradientColor),
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            8),
                                                              ),
                                                              child:
                                                                  MaterialButton(
                                                                onPressed: () {
                                                                  if (controller
                                                                          .mobileNumber
                                                                          .text
                                                                          .length <
                                                                      6) {
                                                                    // CommonMethod.showErrorMsg(
                                                                    //   //  Get.context!,
                                                                    //    msg: "Please enter whatsapp number.");
                                                                    AppNotifier.showErrorSnackBar(
                                                                        message:
                                                                            AppStrings.toastPleaseEnterWhatsappNumber);
                                                                    CommonMethod
                                                                        .hideKeyBoard(
                                                                            Get.context!);
                                                                  } else {
                                                                    controller
                                                                        .getOtpPhoneNoBtnClick();
                                                                    CommonMethod
                                                                        .hideKeyBoard(
                                                                            Get.context!);
                                                                  }
                                                                },
                                                                child: Padding(
                                                                  padding: EdgeInsets
                                                                      .symmetric(
                                                                          horizontal:
                                                                              10.w),
                                                                  child: Text(
                                                                    "Get OTP",
                                                                    maxLines: 1,
                                                                    style: StyleUtility
                                                                        .soraRegularWhiteTextStyle
                                                                        .copyWith(
                                                                            fontSize:
                                                                                TextSizeUtility.textSize14.sp),
                                                                  ),
                                                                ),
                                                              )),
                                                        ),
                                                      ],
                                                    ),

                                              sizedboxheight(10),
                                              controller.userProfileData.value
                                                      .referredBy.isEmpty
                                                  ? Container()
                                                  : referralNumberField(
                                                      controller),
                                              // sizedboxheight(10),

                                              // walletAddressField(controller)
                                              // sizedboxheight(10),
                                              // bioTextFieldEditProfile(controller),
                                            ],
                                          ),
                                        ),
                                      ),
                                      sizedboxheight(16),
                                      Obx(
                                        () => Padding(
                                          padding: EdgeInsets.symmetric(
                                              horizontal: 14.0),
                                          child: CustomButton(
                                            isLoading: controller
                                                .isProfileLoading.value,
                                            buttonText: AppStrings.buttonUpdate,
                                            onTap: () {
                                              controller.updateBtnClick();
                                            },
                                          ),
                                        ),
                                      ),
                                      sizedboxheight(16),
                                    ]))))),
              ]))
            ])));
  }

  @override
  void dispose() {
    super.dispose();
    controller.selectImagePath.value = "";
  }
}
