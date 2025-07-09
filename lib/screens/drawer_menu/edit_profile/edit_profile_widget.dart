import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/logger/app_logger.dart';
import 'package:step_app/networking/api_end_point.dart';
import 'package:step_app/screens/drawer_menu/edit_profile/edit_profile_controller.dart';
import 'package:step_app/screens/set_reminder_module/new_reminder/widgets/pop_up/show_pop_for_gender.dart';
import 'package:step_app/utilities/app_notifier.dart';
import 'package:step_app/utilities/app_strings.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/image_utility.dart';
import 'package:step_app/utilities/style_utility.dart';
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
    validators: validateName,
    hintText: AppStrings.hintFirstname,
  );
}

Widget lastNameTextFieldEditProfile(EditProfileController controller) {
  return BlacktextField(
    title: "Last Name",
    controller: controller.lastNameController,
    validators: validateLastName,
    hintText: AppStrings.hintLastName,
  );
}

Widget countryNameField(EditProfileController controller) {
  return BlacktextField(
    isEnable: false,
    title: "Country",
    controller: controller.countryName,
    hintText: AppStrings.hintLastName,
  );
}

Widget emailTextFieldEditProfile(EditProfileController controller) {
  return Obx(
    () => BlacktextField(
      isEnable: controller.userProfileData.value.isEmailVerify ? false : true,
      title: "Email",
      controller: controller.emailController,
      hintText: AppStrings.hintEnterYourEmailAddress,
      suffixIcon: Icons.verified,
      suffixIconSow: controller.userProfileData.value.isEmailVerify
          ? true
          : false,
    ),
  );
}

Widget countryFieldDropDown(EditProfileController controller) {
  return BlacktextField(
    readonly: true,
    key: controller.countryGlobalKey,
    isEnable: false,
    title: "Country",
    onTapTextField: () async {
      final selected = await showSelectionDialog(
        context: Get.context!,
        key: controller.countryGlobalKey,
        items: controller.countryList,
        itemBuilder: (item, isLast) {
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.name ?? '',
                  style: StyleUtility.soraNormalFFFFFTextStyle,
                ),
                Divider(
                  color: ColorUtility.colorFFFFF.withAlpha(20),
                  thickness: 0.5,
                ),
              ],
            ),
          );
          // Column(
          //   crossAxisAlignment: CrossAxisAlignment.start,
          //   children: [
          //     Text(
          //       item.name,
          //       style: TextStyle(
          //         fontSize: 16,
          //         color: Colors.white,
          //         fontWeight: FontWeight.w500,
          //       ),
          //     ),
          //     if (!isLast) Divider(color: Colors.grey.shade600, thickness: 0.5),
          //   ],
          // );
        },
      );

      if (selected != null) {
        controller.selectCountryType.value = selected.toString();
        controller.countryName.text = selected.name;

        // Optionally reset state and city
        // controller.selectedState.value = '';
        // controller.selectedCity.value = '';
      }
    },
 
    controller: controller.countryName,
    hintText: "Select Country",
    suffixIconSow: true,
    suffixIcon: Icons.arrow_drop_down,
    suffixIconColor: Colors.white,
  );


}

// Widget countryFieldDropDown(EditProfileController controller) {
//   return BlacktextField(
//     readonly: true,
//     key: controller.countryGlobalKey,
//     isEnable: false,
//     title: "Country",
//     onTapTextField: () async {
//       final selected = await showCustomPopupMenu(
//         context: Get.context!,
//         key: controller.countryGlobalKey,
//         items: controller.countryList,
//         itemBuilder: (item, bool isLast) {
//           return ListTile(
//             title: Text(item.name),
//             onTap: () {
//               controller.countryName.text = item.name;
//               Navigator.pop(Get.context!);
//             },
//           );
//         },
//       );
//       if (selected != null) {
//         controller.selectCountryType.value = selected.toString();
//         controller.countryName.text = selected.name.toString();
//       }
//     },
//     controller: controller.countryName,
//     hintText: "Select Country",
//     suffixIconSow: true,
//     suffixIcon: Icons.arrow_drop_down,
//     suffixIconColor: Colors.white,
//   );
// }

Widget stateFieldDropDown(EditProfileController controller) {
  return BlacktextField(
    readonly: true,
    key: controller.stateGlobalKey,
    isEnable: false,
    title: "State",

    onTapTextField: () async {
       final selected = await showSelectionDialog(
        context: Get.context!,
        key: controller.countryGlobalKey,
        items: controller.countryList,
        itemBuilder: (item, isLast) {
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.name ?? '',
                  style: StyleUtility.soraNormalFFFFFTextStyle,
                ),
                Divider(
                  color: ColorUtility.colorFFFFF.withAlpha(20),
                  thickness: 0.5,
                ),
              ],
            ),
          );
        },
      );
      if (selected != null) {
        controller.selectStateType.value = selected.toString();
        controller.stateNameController.text = selected.name.toString();
      }
    },
    controller: controller.stateNameController,
    hintText: "Select State",
    suffixIconSow: true,
    suffixIcon: Icons.arrow_drop_down,
    suffixIconColor: Colors.white,
  );
}

Widget cityFieldDropDown(EditProfileController controller) {
  return BlacktextField(
    readonly: true,
    key: controller.cityGlobalKey,
    isEnable: false,
    title: "City",

    onTapTextField: () async {
     final selected = await showSelectionDialog(
        context: Get.context!,
        key: controller.countryGlobalKey,
        items: controller.countryList,
        itemBuilder: (item, isLast) {
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.name ?? '',
                  style: StyleUtility.soraNormalFFFFFTextStyle,
                ),
                Divider(
                  color: ColorUtility.colorFFFFF.withAlpha(20),
                  thickness: 0.5,
                ),
              ],
            ),
          );
        });

      if (selected != null) {
        controller.selectCityType.value = selected.toString();
        controller.cityNameController.text = selected.name.toString();
      }
    },
    controller: controller.cityNameController,
    hintText: "Select City",
    suffixIconSow: true,
    suffixIcon: Icons.arrow_drop_down,
    suffixIconColor: Colors.white,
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
    readOnly: true,
    fillColor: ColorUtility.color202020,
    suffix: InkWell(
      onTap: () {
        Clipboard.setData(ClipboardData(text: controller.referredBy.text));
        AppNotifier.showSuccessSnackBar(message: AppStrings.toastCopied);
      },
      child: Container(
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
