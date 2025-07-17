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
import 'package:step_app/widgets/textfield/blacktextfield.dart';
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
                      borderRadius: borderRadiuscircular(135 / 2),
                    ),
                    child: InkWell(
                      splashColor: Colors.transparent,
                      onTap: () {
                        controller.profilePictureOnClick();
                      },
                      child: Stack(
                        children: [
                          Container(
                            width: 135,
                            height: 135,
                            decoration: BoxDecoration(
                              border: borderCustom(),
                              borderRadius: borderRadiuscircular(135 / 2),
                            ),
                            child: ClipOval(
                              child: Obx(
                                () => controller.isLoading.value
                                    ? circleProgressIndCustom()
                                    : controller.selectImagePath.value == "" &&
                                          controller
                                                  .userProfileData
                                                  .value
                                                  .profilePicName ==
                                              ""
                                    ? Icon(
                                        Icons.person_2_outlined,
                                        color: Colors.grey,
                                        size: getHeight(0.05),
                                      )
                                    : controller.selectImagePath.value == ""
                                    ? cachedNetworkImageCustom(
                                        ApiEndPoint.imageBaseURLProfilePic +
                                            controller
                                                .userProfileData
                                                .value
                                                .profilePicName,
                                      )
                                    : Image.file(
                                        File(controller.selectImagePath.value),
                                        fit: BoxFit.cover,
                                      ),
                              ),
                            ),
                          ),
                          Positioned(
                            right: 0,
                            bottom: 25,
                            child: Container(
                              width: 25,
                              height: 25,
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  colors: ColorUtility.borderButtonColor,
                                ),
                                borderRadius: BorderRadius.circular(8.0),
                              ),
                              child: Image.asset(ImageUtility.camera),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                sizedboxheight(10),
                Column(
                  children: [
                    Obx(
                      () => Text(
                        controller.userProfileData.value.name,
                        style: StyleUtility.ts16white600SoroFBFBFF.copyWith(
                          fontSize: 20.sp,
                        ),
                      ),
                    ),
                    sizedboxheight(15.h),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 10.sp,
                            vertical: 8.h,
                          ),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(6.0),
                            border: Border.all(
                              color: ColorUtility.color595959,
                              width: 0.5,
                            ),
                            gradient: LinearGradient(
                              colors: ColorUtility.borderButtonColor10opacity,
                            ),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                "Rank - ",
                                style: StyleUtility.dmSasBoldFBFBFBTextStyle
                                    .copyWith(fontSize: 14.sp),
                              ),
                              Obx(
                                () => Text(
                                  controller.userProfileData.value.userRank,
                                  style: StyleUtility.dmSasBoldFBFBFBTextStyle
                                      .copyWith(
                                        fontSize: 16.sp,
                                        color: ColorUtility.color56E3FF,
                                      ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    ],
  );
}

Widget firstNameTextFieldEditProfile(EditProfileController controller) {
  return BlacktextField(
    title: "First Name",
    controller: controller.firstNameController,
    inputFormatter: [FilteringTextInputFormatter.deny(RegExp(r'\s'))],
    validators: validateName,
    hintText: AppStrings.hintFirstname,
  );
}

Widget lastNameTextFieldEditProfile(EditProfileController controller) {
  return BlacktextField(
    title: "Last Name",
    controller: controller.lastNameController,
    validators: validateLastName,
    inputFormatter: [FilteringTextInputFormatter.deny(RegExp(r'\s'))],
    hintText: AppStrings.hintLastName,
  );
}

Widget countryNameField(EditProfileController controller) {
  return BlacktextField(
    isEnable: false,
    title: "Country Timezone",
    controller: controller.countryName,
    inputTextStyle: StyleUtility.inputTextStyle.copyWith(
      fontSize: TextSizeUtility.textSize14.sp,
      color: Colors.grey,
    ),
    hintText: AppStrings.hintLastName,
    hintTextStyle: StyleUtility.inputTextStyle.copyWith(color: Colors.grey),
  );
}

Widget emailTextFieldEditProfile(EditProfileController controller) {
  return Obx(
    () => BlacktextField(
      isEnable: controller.userProfileData.value.isEmailVerify ? false : true,
      title: "Email",
      controller: controller.emailController,

      hintText: AppStrings.hintEnterYourEmailAddress,
      inputTextStyle: StyleUtility.inputTextStyle.copyWith(
        fontSize: TextSizeUtility.textSize14.sp,
        color: controller.userProfileData.value.isEmailVerify == false
            ? Colors.white
            : Colors.grey,
      ),
      suffixIcon: Icons.verified,
      suffixIconSow: controller.userProfileData.value.isEmailVerify
          ? true
          : false,
    ),
  );
}

Widget mobileNumberTextFieldEditProfile(EditProfileController controller) {
  return Obx(
    () => PhoneNumberTextField(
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

      hintText: AppStrings.hintEnterYourWhatsappNumber,
      suffixIcon: controller.userProfileData.value.isPhoneVerify == false
          ? null
          : const Icon(Icons.verified, color: Colors.green),
      hintTextStyle: StyleUtility.hintTextStyle.copyWith(
        color: controller.userProfileData.value.isPhoneVerify == false
            ? Colors.white
            : Colors.grey,
      ),
      onChanged: (value) {
        AppLogger.logD("Value number${value!.completeNumber}");
        controller.countryCode.value = value.countryCode;
        AppLogger.logD(
          "country code is from input number ${controller.countryCode}",
        );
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
    ),
  );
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
          gradient: LinearGradient(colors: ColorUtility.blueGradientColor),
        ),
        child: SizedBox(
          height: 16.h,
          width: 16.w,
          child: Image.asset(ImageUtility.copy),
        ),
      ),
    ),
    inputTextHeader: "Referred By",
    controller: controller.referredBy,
    inputTextStyle: StyleUtility.inputTextStyle.copyWith(color: Colors.grey),
    hintText: controller.referredBy.text,
  );
}

// Widget filterSearch(filterProductsByCountry) {
//   return Padding(
//     padding: const EdgeInsets.all(16.0),
//     child: TextField(
//       style: StyleUtility.soraRegularFFFFFTextStyle.copyWith(fontSize: 14.sp),
//       decoration: InputDecoration(labelText: 'Search Country'),
//       onChanged: filterProductsByCountry,
//     ),
//   );
// }

Widget filterSearch(Function(String) onChanged) {
  return Padding(
    padding: const EdgeInsets.all(16.0),
    child: TextField(
      onChanged: onChanged,
      style: StyleUtility.soraRegularFFFFFTextStyle.copyWith(
        fontSize: 14.sp,
        color: Colors.white,
      ),
      decoration: InputDecoration(
        labelText: 'Search country',
        labelStyle: TextStyle(color: Colors.white54),
        filled: true,
        fillColor: Colors.grey[900],
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: Colors.grey),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: Colors.deepPurple),
        ),
      ),
    ),
  );
}

