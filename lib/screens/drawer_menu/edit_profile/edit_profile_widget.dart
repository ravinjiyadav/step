import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/logger/app_logger.dart';
import 'package:step_app/networking/api_end_point.dart';
import 'package:step_app/screens/drawer_menu/edit_profile/edit_profile_controller.dart';
import 'package:step_app/utilities/app_notifier.dart';
import 'package:step_app/utilities/app_strings.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/image_utility.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/utilities/text_size_utility.dart';
import 'package:step_app/widgets/no_data_found.dart';
import 'package:step_app/widgets/textfield/phone_number_field.dart';
import 'package:step_app/widgets/textfield/textfield.dart';
import 'package:step_app/widgets/textfield/validations_field.dart';

Widget profileContainer(EditProfileController controller) {
  return Stack(
    children: [
      Positioned(
        child: SizedBox(
          height: 198.h,
          child: Image.asset(ImageUtility.maskWithSprinkleImg),
        ),
      ),
      Padding(
        padding: EdgeInsets.all(8.w),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Column(
              children: [
                sizedboxheight(10),
                Center(
                  child: Container(
                      width: 135,
                      height: 135,
                      decoration: BoxDecoration(
                          border: borderCustom(),
                          borderRadius: borderRadiuscircular(135 / 2)),
                      child: InkWell(
                        splashColor: Colors.transparent,
                        onTap: () {
                          controller.profilePictureOnClick();
                        },
                        child: Stack(children: [
                          Container(
                              width: 135,
                              height: 135,
                              decoration: BoxDecoration(
                                  border: borderCustom(),
                                  borderRadius: borderRadiuscircular(135 / 2)),
                              child: ClipOval(
                                  child: Obx(() => controller.isLoading.value
                                      ? circleProgressIndCustom()
                                      : controller.selectImagePath.value ==
                                                  "" &&
                                              controller.userProfileData.value
                                                      .profilePicName ==
                                                  ""
                                          ? Icon(
                                              Icons.person_2_outlined,
                                              color: Colors.grey,
                                              size: getHeight(0.05),
                                            )
                                          : controller.selectImagePath.value ==
                                                  ""
                                              ? cachedNetworkImageCustom(
                                                  ApiEndPoint
                                                          .imageBaseURLProfilePic +
                                                      controller.userProfileData
                                                          .value.profilePicName)
                                              : Image.file(
                                                  File(
                                                    controller
                                                        .selectImagePath.value,
                                                  ),
                                                  fit: BoxFit.cover,
                                                )))),
                          Positioned(
                            right: 0,
                            bottom: 25,
                            child: Container(
                              width: 25,
                              height: 25,
                              decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                      colors: ColorUtility.borderButtonColor),
                                  borderRadius: BorderRadius.circular(8.0)),
                              child: Image.asset(ImageUtility.camera),
                            ),
                          ),
                        ]),
                      )),
                ),
                sizedboxheight(10),
                Column(
                  children: [
                    Obx(() => Text(
                          controller.userProfileData.value.name,
                          style: StyleUtility.ts16white600SoroFBFBFF
                              .copyWith(fontSize: 20.sp),
                        )),
                    sizedboxheight(15.h),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          padding: EdgeInsets.symmetric(
                              horizontal: 10.sp, vertical: 8.h),
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(6.0),
                              border: Border.all(
                                  color: ColorUtility.color595959, width: 0.5),
                              gradient: LinearGradient(
                                  colors:
                                      ColorUtility.borderButtonColor10opacity)),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                "Rank - ",
                                style: StyleUtility.dmSasBoldFBFBFBTextStyle
                                    .copyWith(
                                  fontSize: 14.sp,
                                ),
                              ),
                              Obx(() =>
                                  // GradientText(
                                  //       controller.userProfileData.value.userRank,
                                  //       gradient: gradient,
                                  //       style: StyleUtility.dmSasBoldFBFBFBTextStyle
                                  //           .copyWith(fontSize: 16.sp),
                                  //     )
                                  Text(
                                    controller.userProfileData.value.userRank,
                                    style: StyleUtility.dmSasBoldFBFBFBTextStyle
                                        .copyWith(
                                            fontSize: 16.sp,
                                            color: ColorUtility.color56E3FF),
                                  ))
                            ],
                          ),
                        ),
                      ],
                    )
                  ],
                )
              ],
            ),
            // SizedBox(
            //   width: 65.w,
            //   child: Image.asset(ImageUtility.sprinkleRight),
            // ),
          ],
        ),
      ),
    ],
  );
}

Widget firstNameTextFieldEditProfile(EditProfileController controller) {
  return SimpleTextField(
      borderTransparent: true,
      inputTextHeader: "First Name",
      validators: validateName,
      fillColor: ColorUtility.color202020,
      controller: controller.firstNameController,
      // hintText: "Enter Your First Name");
      hintText: AppStrings.hintFirstname);
}

Widget lastNameTextFieldEditProfile(EditProfileController controller) {
  return SimpleTextField(
      borderTransparent: true,
      inputTextHeader: "Last Name",
      fillColor: ColorUtility.color202020,
      // validators: validateName,
      controller: controller.lastNameController,
      hintText: AppStrings.hintLastName);
}

Widget countryNameField(EditProfileController controller) {
  return SimpleTextField(
      inputTextHeader: "Country",
      borderDisableTransparent: true,
      enabled: false,
      controller: controller.countryName,
      fillColor: Colors.grey.withValues(alpha: 0.2),
      inputTextStyle: StyleUtility.inputTextStyle.copyWith(color: Colors.grey),
      hintText: controller.countryName.text);
}

Widget emailTextFieldEditProfile(EditProfileController controller) {
  return Obx(() => ProfileEmailTextField(
      //  enabled: controller.userProfileData.value.isEmailVerify,
      borderDisableTransparent: true,
      borderTransparent: true,
      enabled: controller.userProfileData.value.isEmailVerify ? false : true,
      inputTextHeader: "Email",
      validators: validateEmail,
      fillColor:
          //  controller.userProfileData.value.isEmailVerify
          // controller.isLoading == false
          // ? Colors.transparent
          // :
          Colors.grey.withValues(alpha: 0.2),
      controller: controller.emailController,
      inputTextStyle: StyleUtility.inputTextStyle.copyWith(
          color: controller.userProfileData.value.isEmailVerify == false
              ? Colors.white
              : Colors.grey),
      suffixImageShow: controller.userProfileData.value.isEmailVerify,
      hintText: "Enter your email address"));
}

Widget mobileNumberTextFieldEditProfile(EditProfileController controller) {
  return Obx(() => PhoneNumberTextField(
        title: "Whatsapp Number",
        disabledBorderRadius: BorderRadius.circular(6.r),
        isEnable: controller.userProfileData.value.isPhoneVerify ? false : true,
        controller: controller.mobileNumber,
        style: StyleUtility.ts16white400SoroFBF8FF.copyWith(
          color: controller.userProfileData.value.isPhoneVerify == false
              ? Colors.white
              : Colors.grey,
        ),
        borderTransparent: true,
        fillColor:
            // controller.userProfileData.value.isPhoneVerify == false
            // ? Colors.transparent
            // :
            Colors.grey.withValues(alpha: 0.2),
        hintText: AppStrings.hintEnterYourWhatsappNumber,
        suffixIcon: controller.userProfileData.value.isPhoneVerify == false
            ? null
            : const Icon(
                Icons.verified,
                color: Colors.green,
              ),
        hintTextStyle: StyleUtility.hintTextStyle.copyWith(
          color: controller.userProfileData.value.isPhoneVerify == false
              ? Colors.white
              : Colors.grey,
          fontSize: TextSizeUtility.textSize16.sp,
        ),
        onChanged: (value) {
          AppLogger.logD("Value number${value!.completeNumber}");
          controller.countryCode.value = value.countryCode;
          AppLogger.logD(
              "country code is from input number ${controller.countryCode}");
          controller.update();
          return null;
        },
        initialValue: controller.countryCode.value,
        onCountryChanged: (country) {
          controller.mobileNumber.clear();
          return null;
        },
        dropdownTextStyle: StyleUtility.ts16white400SoroFBF8FF.copyWith(
          color: controller.userProfileData.value.isPhoneVerify == false
              ? Colors.white
              : Colors.grey,
        ),
      ));
}

Widget referralNumberField(EditProfileController controller) {
  return SimpleTextField(
      // enabled: false,
      readOnly: true,
      fillColor: ColorUtility.color202020,
      suffix: InkWell(
        onTap: () {
          Clipboard.setData(ClipboardData(text: controller.referredBy.text));
          AppNotifier.showSuccessSnackBar(message: AppStrings.toastCopied);
        },
        child: Container(
          // height: 34,
          width: 38,
          padding: EdgeInsets.all(6.0),
          alignment: Alignment.center,
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8.0),
              gradient: LinearGradient(colors: ColorUtility.blueGradientColor)),
          child: SizedBox(
              height: 16.h, width: 16.w, child: Image.asset(ImageUtility.copy)),
        ),
      ),
      inputTextHeader: "Referred By",
      // fillColor: Colors.grey.withValues(alpha: 0.2),
      controller: controller.referredBy,
      inputTextStyle: StyleUtility.inputTextStyle.copyWith(color: Colors.grey),
      hintText: controller.referredBy.text);
}

// Widget walletAddressField(EditProfileController controller) {
//   return SimpleTextField(
//       enabled: true,
//       suffix: InkWell(
//         onTap: () {
//           Clipboard.setData(ClipboardData(text: "Textt"));

//           AppNotifier.showSuccessSnackBar(message: AppStrings.toastCopied);
//         },
//         child: Container(
//           height: 32,
//           width: 38,
//           alignment: Alignment.center,
//           decoration: BoxDecoration(
//               borderRadius: BorderRadius.circular(8.0),
//               gradient: LinearGradient(colors: ColorUtility.blueGradientColor)),
//           child: SizedBox(
//               height: 16.h, width: 16.w, child: Image.asset(ImageUtility.copy)),
//         ),
//       ),
//       inputTextHeader: "Wallet Address",
//       // fillColor: Colors.grey.withValues(alpha: 0.2),
//       controller: controller.walletAddressField,
//       inputTextStyle: StyleUtility.inputTextStyle.copyWith(color: Colors.grey),
//       hintText: "Wallet Address");
// }
