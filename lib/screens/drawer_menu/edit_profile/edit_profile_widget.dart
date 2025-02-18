import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:intl_phone_field/intl_phone_field.dart';
import 'package:intl_phone_field/phone_number.dart';
import 'package:step_app/logger/app_logger.dart';
import 'package:step_app/networking/api_end_point.dart';
import 'package:step_app/screens/drawer_menu/edit_profile/edit_profile_controller.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/image_utility.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/utilities/text_size_utility.dart';
import 'package:step_app/utilities/textfield.dart';
import 'package:step_app/widgets/no_data_found.dart';
import 'package:step_app/widgets/textfield/validations_field.dart';

Widget profileContainer(EditProfileController controller) {
  return Column(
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
                            : controller.selectImagePath.value == "" &&
                                    controller.userProfileData.value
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
                                            controller.userProfileData.value
                                                .profilePicName)
                                    : Image.file(
                                        File(
                                          controller.selectImagePath.value,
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
      Obx(() => Text(
            controller.userProfileData.value.name,
            style:
                StyleUtility.ts16white600SoroFBFBFF.copyWith(fontSize: 20.sp),
          ))
    ],
  );
}

Widget firstNameTextFieldEditProfile(EditProfileController controller) {
  return SimpleTextField(
      inputTextHeader: "First Name",
      validators: validateName,
      controller: controller.firstNameController,
      // hintText: "Enter Your First Name");
      hintText: "Enter your first name ");
}

Widget lastNameTextFieldEditProfile(EditProfileController controller) {
  return SimpleTextField(
      inputTextHeader: "Last Name",
      // validators: validateName,
      controller: controller.lastNameController,
      hintText: "Enter your last name");
}

Widget countryNameField(EditProfileController controller) {
  return SimpleTextField(
      inputTextHeader: "Country",
      enabled: false,
      controller: controller.countryName,
      fillColor: Colors.grey.withOpacity(0.2),
      inputTextStyle: StyleUtility.inputTextStyle.copyWith(color: Colors.grey),
      hintText: controller.countryName.text);
}

// Widget emailTextFieldEditProfile(EditProfileController controller) {
//   return Obx(() => SimpleTextField(
//       enabled: controller.userProfileData.value.editEmailEnable,
//       inputTextHeader: "Email",
//       validators: validateEmail,
//       fillColor: controller.userProfileData.value.editEmailEnable
//           ? Colors.transparent
//           : Colors.grey.withOpacity(0.2),
//       controller: controller.emailController,
//       inputTextStyle: StyleUtility.inputTextStyle.copyWith(
//           color: controller.userProfileData.value.editEmailEnable
//               ? Colors.white
//               : Colors.grey),
//       hintText: "Enter Your Email Address"));
// }

Widget emailTextFieldEditProfile(EditProfileController controller) {
  return Obx(() => ProfileEmailTextField(
      //  enabled: controller.userProfileData.value.isEmailVerify,
      enabled: controller.userProfileData.value.isEmailVerify ? false : true,
      inputTextHeader: "Email",
      validators: validateEmail,
      fillColor: controller.userProfileData.value.isEmailVerify == false
          ? Colors.transparent
          : Colors.grey.withOpacity(0.2),
      controller: controller.emailController,
      inputTextStyle: StyleUtility.inputTextStyle.copyWith(
          color: controller.userProfileData.value.isEmailVerify == false
              ? Colors.white
              : Colors.grey),
      // suffixImageShow: true,
      suffixImageShow: controller.userProfileData.value.isEmailVerify,
      hintText: "Enter your email address"));
}

Widget mobileNumberTextFieldEditProfile(EditProfileController controller) {
  return Obx(() =>
      Column(crossAxisAlignment: CrossAxisAlignment.center, children: [
        Row(
          children: [
            Text('Whatsapp Number',
                style: StyleUtility.ts14white400SoroFBF8FF
                    .copyWith(fontSize: TextSizeUtility.textSize16.sp))
          ],
        ),
        sizedboxheight(6.h),
        Material(
          borderRadius: BorderRadius.circular(5.0),
          color: Colors.transparent,
          elevation: 0,
         
          child: IntlPhoneField(
            enabled:
                 controller.userProfileData.value.isPhoneVerify ? false : true,
              //  false,
            controller: controller.mobileNumber,
            inputFormatters: [
              FilteringTextInputFormatter.digitsOnly, // Allows only digits
            ],
            keyboardType: TextInputType.number,
            showCursor: false,
            cursorColor: ColorUtility.colorFBF8FF,
            textAlign: TextAlign.start,
            style: StyleUtility.ts14white400SoroFBF8FF.copyWith(
              fontSize: TextSizeUtility.textSize16.sp,
              color:
               controller.userProfileData.value.isPhoneVerify == false
                  ? Colors.white
                  :
                   Colors.grey,
            ),
            // validator: (phone) {
            //   if (phone == null || phone.number.isEmpty) {
            //     return 'Please enter a valid whatsapp number';
            //   }
            //   return null;
            // },
            decoration: InputDecoration(
              fillColor: 
              controller.userProfileData.value.isPhoneVerify == false
                  ? Colors.transparent
                  :
                  
                   Colors.grey.withOpacity(0.2),
              hintText: "Enter your whatsapp number",
              suffixIcon:
                  controller.userProfileData.value.isPhoneVerify == false
                      ? null
                      : const Icon(
                          Icons.verified,
                          color: Colors.green,
                        ),
              hintStyle: StyleUtility.hintTextStyle.copyWith(
                color:
                 controller.userProfileData.value.isPhoneVerify == false
                    ? Colors.white
                    : 
                    Colors.grey,
                fontSize: TextSizeUtility.textSize16.sp,
              ),
              contentPadding:
                  EdgeInsets.only(top: 10.h, bottom: 10.h, right: 8.w),
              filled: true,
              counterText: "",
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(4.r),
                borderSide: BorderSide(
                    color: ColorUtility.colorFBF8FF.withOpacity(0.30),
                    width: 1),
              ),
              disabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10.r),
                borderSide: BorderSide(
                    color: ColorUtility.colorFBF8FF.withOpacity(0.30),
                    width: 1),
              ),
              errorStyle: TextStyle(color: Colors.red),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(4.r),
                borderSide: BorderSide(
                    color: ColorUtility.colorFBF8FF.withOpacity(0.30),
                    width: 1),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(4.r),
                borderSide: BorderSide(
                    color: ColorUtility.colorFBF8FF.withOpacity(0.30),
                    width: 1),
              ),
              focusedErrorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(4.r),
                borderSide: BorderSide(
                    color: ColorUtility.colorFBF8FF.withOpacity(0.30),
                    width: 1),
              ),
              errorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(4.r),
                borderSide: const BorderSide(
                  color: ColorUtility.color999999,
                ),
              ),
            ),
            onChanged: (PhoneNumber value) {
              AppLogger.logD("Value number${value.completeNumber}");
              controller.countryCode.value = value.countryCode;
              AppLogger.logD(
                  "country code is from input number ${controller.countryCode}");
              controller.update();
            },
            initialValue: controller.countryCode.value,
            dropdownIcon: const Icon(
              Icons.keyboard_arrow_down_outlined,
              color: ColorUtility.colorFBF8FF,
            ),
            onCountryChanged: (country){
              controller.mobileNumber.clear();
            },
            dropdownIconPosition: IconPosition.trailing,
            dropdownTextStyle: StyleUtility.ts14white400SoroFBF8FF.copyWith(
              fontSize: TextSizeUtility.textSize16.sp,
              color: controller.userProfileData.value.isPhoneVerify == false
                  ? Colors.white
                  : Colors.grey,
            ),
            flagsButtonPadding: EdgeInsets.only(left: 5.h),
          ),
        )
      ]));
}

Widget referralNumberField(EditProfileController controller) {
  return SimpleTextField(
      enabled: false,
      inputTextHeader: "Referred By",
      fillColor: Colors.grey.withOpacity(0.2),
      controller: controller.referredBy,
      inputTextStyle: StyleUtility.inputTextStyle.copyWith(color: Colors.grey),
      hintText: controller.referredBy.text);
}

//
//
// Widget bioTextFieldEditProfile(EditProfileController controller) {
//   return SizedBox(
//       child: Column(
//     crossAxisAlignment: CrossAxisAlignment.start,
//     children: [
//       Text(
//         "Bio",
//         style: StyleUtility.soraRegularWhiteTextStyle.copyWith(
//             fontSize: TextSizeUtility.textSize16.sp,
//             fontWeight: FontWeight.w400),
//       ),
//       sizedboxheight(10),
//       TextFormField(
//         controller: controller.bioController,
//         textAlign: TextAlign.start,
//         maxLines: 6,
//         style: StyleUtility.inputTextStyle,
//         textAlignVertical: TextAlignVertical.center,
//         // validator: validaterequired,
//         decoration: InputDecoration(
//           fillColor: Colors.transparent,
//           hintStyle: StyleUtility.hintTextStyle,
//           hintText: "Enter Bio",
//           border: OutlineInputBorder(
//             borderRadius: BorderRadius.circular(4.r),
//             borderSide: BorderSide(
//                 color: ColorUtility.colorFBF8FF.withOpacity(0.30), width: 1),
//           ),
//           disabledBorder: OutlineInputBorder(
//             borderRadius: BorderRadius.circular(10.r),
//             borderSide: BorderSide(
//                 color: ColorUtility.colorFBF8FF.withOpacity(0.30), width: 1),
//           ),
//           enabledBorder: OutlineInputBorder(
//             borderRadius: BorderRadius.circular(4.r),
//             borderSide: BorderSide(
//                 color: ColorUtility.colorFBF8FF.withOpacity(0.30), width: 1),
//           ),
//           focusedBorder: OutlineInputBorder(
//             borderRadius: BorderRadius.circular(4.r),
//             borderSide: BorderSide(
//                 color: ColorUtility.colorFBF8FF.withOpacity(0.30), width: 1),
//           ),
//           focusedErrorBorder: OutlineInputBorder(
//             borderRadius: BorderRadius.circular(4.r),
//             borderSide: BorderSide(
//                 color: ColorUtility.colorFBF8FF.withOpacity(0.30), width: 1),
//           ),
//           errorBorder: OutlineInputBorder(
//             borderRadius: BorderRadius.circular(4.r),
//             borderSide: const BorderSide(
//               color: ColorUtility.color999999,
//             ),
//           ),
//         ),
//       ),
//     ],
//   ));
// }
