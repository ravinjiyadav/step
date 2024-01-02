// ignore_for_file: prefer_const_constructors

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:path/path.dart';
import 'package:step_app/screens/bottomNavigation/settings/help%20support/help_support_controller.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/image_utility.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/utilities/text_size_utility.dart';
import 'package:step_app/utilities/textfield.dart';
import 'package:step_app/widgets/buttons/custom_button.dart';
import 'package:step_app/widgets/no_data_found.dart';
import 'package:step_app/widgets/textfield/validations_field.dart';

Widget nameTextFieldWidget(HelpSupportController controller) {
  return SimpleTextField(
    inputTextHeader: "Name",
    star: true,
    validators: validateName,
    controller: controller.nameController,
    hintText: "Enter your full name",
  );
}

Widget emailTextFieldWidget(HelpSupportController controller) {
  return SimpleTextField(
      inputTextHeader: "Email",
      validators: validateEmail,
      star: true,
      controller: controller.emailController,
      hintText: "Enter email address");
}

Widget phoneTextFieldWidget(HelpSupportController controller) {
  return SimpleTextField(
      inputTextHeader: "Phone no.",
      // validators: validateMobile,
      textInputType: TextInputType.number,
      // star: true,
      controller: controller.phoneController,
      hintText: "Enter Phone no.");
}

Widget subjectTextFieldWidget(HelpSupportController controller) {
  return SimpleTextField(
      inputTextHeader: "Subject",
      star: true,
      validators: validateSubjectrequired,
      controller: controller.subjectController,
      hintText: "Enter subject");
}

Widget deviceNameTextFieldWidget(HelpSupportController controller) {
  return SimpleTextField(
      inputTextHeader: "Device Name",
      star: true,
      validators: validateDeviceNameRequired,
      controller: controller.deviceNameController,
      hintText: "Enter Device Name");
}

Widget messageBoxTextField(HelpSupportController controller) {
  return SizedBox(
      child: Column(
    children: [
      Row(
        children: [
          Text(
            "Message",
            style: StyleUtility.soraRegularWhiteTextStyle.copyWith(
                fontSize: TextSizeUtility.textSize16.sp,
                fontWeight: FontWeight.w400),
          ),
          Text("*",
              style: StyleUtility.soraRegularWhiteTextStyle.copyWith(
                fontSize: TextSizeUtility.textSize16.sp,
                color: ColorUtility.colorFC2E2E,
                fontWeight: FontWeight.w400,
              ))
        ],
      ),
      sizedboxheight(8),
      TextFormField(
        controller: controller.messageController,
        textAlign: TextAlign.start,
        maxLines: 6,
        style: StyleUtility.inputTextStyle,
        textAlignVertical: TextAlignVertical.center,
        validator: validateMessagerequired,
        decoration: InputDecoration(
          fillColor: Colors.transparent,
          hintStyle: StyleUtility.hintTextStyle,
          hintText: "Enter Message",
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(4.r),
            borderSide: BorderSide(
                color: ColorUtility.colorFBF8FF.withOpacity(0.30), width: 1),
          ),
          disabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10.r),
            borderSide: BorderSide(
                color: ColorUtility.colorFBF8FF.withOpacity(0.30), width: 1),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(4.r),
            borderSide: BorderSide(
                color: ColorUtility.colorFBF8FF.withOpacity(0.30), width: 1),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(4.r),
            borderSide: BorderSide(
                color: ColorUtility.colorFBF8FF.withOpacity(0.30), width: 1),
          ),
          focusedErrorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(4.r),
            borderSide: BorderSide(
                color: ColorUtility.colorFBF8FF.withOpacity(0.30), width: 1),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(4.r),
            borderSide: BorderSide(
              color: ColorUtility.color999999,
            ),
          ),
        ),
      ),
    ],
  ));
}

Widget sendBtnHelp(HelpSupportController controller) {
  return CustomButton(
    buttonText: "Submit",
    onTap: () {
      controller.sendBtnClick();
    },
  );
}

Widget imageUploadHelpWidget(HelpSupportController controller) {
  return Column(
    children: [
      Row(
        children: [
          Expanded(
            child: Text(
              "Please upload a screenshot for reference",
              style: StyleUtility.soraRegularWhiteTextStyle.copyWith(
                  fontSize: TextSizeUtility.textSize16.sp,
                  fontWeight: FontWeight.w400),
            ),
          ),
          // Text("*",
          //     style: StyleUtility.soraRegularWhiteTextStyle.copyWith(
          //       fontSize: TextSizeUtility.textSize16.sp,
          //       color: ColorUtility.colorFC2E2E,
          //       fontWeight: FontWeight.w400,
          //     ))
        ],
      ),
      sizedboxheight(8),
      Obx(
        () => Container(
          width: getWidth(),
          height: 150.h,
          decoration: BoxDecoration(
            border: Border.all(
                color: ColorUtility.colorFBF8FF.withOpacity(0.30), width: 1),
            borderRadius: borderRadiuscircular(4.r),
          ),
          child: controller.isLoadingImage.value
              ? circleProgressIndCustom()
              : controller.imagePath.value != ""
                  ? Stack(
                      children: [
                        Center(
                          child: Image.file(File(controller.imagePath.value)),
                        ),
                        Positioned(
                            top: 5.h,
                            right: 5.h,
                            child: InkWell(
                              onTap: () {
                                controller.imagePath.value = '';
                              },
                              child: Icon(
                                Icons.cancel,
                                color: Colors.white,
                              ),
                            ))
                      ],
                    )
                  : InkWell(
                      onTap: () {
                        controller.imagePickOnClick();
                      },
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SizedBox(
                            width: 40.h,
                            height: 40.h,
                            child: Image.asset(ImageUtility.uploadIcon),
                          ),
                          // Container(
                          //   padding: EdgeInsets.symmetric(horizontal: 20.w),
                          //   child: Text(
                          //       'Please upload a screenshot to help us better assist you',
                          //       textAlign: TextAlign.center,
                          //       style: StyleUtility.ts12white300Soro),
                          // ),
                          Text('upload',
                              style: StyleUtility.inputTextStyle
                                  .copyWith(color: ColorUtility.colorFFFFF)),
                        ],
                      ),
                    ),
        ),
      )
    ],
  );
}

Widget videoUploadHelpWidget(HelpSupportController controller) {
  return Column(
    children: [
      Row(
        children: [
          Expanded(
            child: Text(
              "Please upload a video for reference",
              style: StyleUtility.soraRegularWhiteTextStyle.copyWith(
                  fontSize: TextSizeUtility.textSize16.sp,
                  fontWeight: FontWeight.w400),
            ),
          ),
          // Text("*",
          //     style: StyleUtility.soraRegularWhiteTextStyle.copyWith(
          //       fontSize: TextSizeUtility.textSize16.sp,
          //       color: ColorUtility.colorFC2E2E,
          //       fontWeight: FontWeight.w400,
          //     ))
        ],
      ),
      sizedboxheight(8),
      Obx(() => Container(
            width: getWidth(),
            height: 150.h,
            decoration: BoxDecoration(
              border: Border.all(
                  color: ColorUtility.colorFBF8FF.withOpacity(0.30), width: 1),
              borderRadius: borderRadiuscircular(4.r),
            ),
            child: controller.isLoadingVideo.value
                ? circleProgressIndCustom()
                : controller.videoPath.value != ""
                    ? Stack(
                        children: [
                          Center(
                            child: Container(
                              padding: EdgeInsets.all(8.h),
                              child: Text(
                                basename(controller.videoPath.value),
                                textAlign: TextAlign.center,
                                style: StyleUtility.ts12white400Soro,
                              ),
                            ),
                          ),
                          Positioned(
                              top: 5.h,
                              right: 5.h,
                              child: InkWell(
                                onTap: () {
                                  controller.videoPath.value = '';
                                },
                                child: Icon(
                                  Icons.cancel,
                                  color: Colors.white,
                                ),
                              ))
                        ],
                      )
                    : InkWell(
                        onTap: () {
                          controller.videoOnClick();
                        },
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            SizedBox(
                              width: 40.h,
                              height: 40.h,
                              child: Image.asset(ImageUtility.uploadIcon),
                            ),
                            // Container(
                            //   padding: EdgeInsets.symmetric(horizontal: 20.w),
                            //   child: Text(
                            //       'Please upload a video to help us better assist you ',
                            //       textAlign: TextAlign.center,
                            //       style: StyleUtility.ts12white300Soro),
                            // ),
                            Text('upload',
                                style: StyleUtility.inputTextStyle
                                    .copyWith(color: ColorUtility.colorFFFFF)),
                          ],
                        ),
                      ),
          ))
    ],
  );
}
