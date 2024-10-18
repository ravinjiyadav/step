// ignore_for_file: prefer_const_constructors

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:path/path.dart';
import 'package:step_app/models/ticket_raised_history_model.dart';
import 'package:step_app/screens/drawer_menu/help%20support/help_support_controller.dart';
import 'package:step_app/screens/drawer_menu/ticket_raise/ticket_raise_controller.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/image_utility.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/utilities/text_size_utility.dart';
import 'package:step_app/utilities/textfield.dart';
import 'package:step_app/widgets/buttons/button.dart';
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
      hintText: "Enter phone no.");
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
      hintText: "Enter device name");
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
          hintText: "Enter message",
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

////////////Close Ticket Dialog Add
Future<bool> closeTicketDialog(
    TicketRaiseController controller, TicketRaisedHistoryModel data) async {
  final showPopUp = await showDialog(
    context: Get.context!,
    builder: (BuildContext context) {
      return AlertDialog(
        backgroundColor: ColorUtility.bgColor,
        titlePadding: EdgeInsets.all(22.h).copyWith(bottom: 5.h),
        contentPadding: EdgeInsets.all(16.h),
        shape: RoundedRectangleBorder(borderRadius: borderRadiuscircular(8.r)),
        content: SizedBox(
          width: double.infinity,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Expanded(
                child: Text("Are you sure you want to close the ticket?",
                    textAlign: TextAlign.center,
                    style: StyleUtility.ts14white400Soro),
              ),
            ],
          ),
        ),
        actionsAlignment: MainAxisAlignment.center,
        actions: <Widget>[
          Button(
            onPressed: () async {
              await controller.closeTicketApi(data.ticketNumber);
              controller.refreshPage();
              Get.back();
            },
            buttonName: 'Yes',
            btnWidth: getWidth(0.23),
            btnHeight: getHeight(0.045),
            btnfontsize: 12.sp,
            borderRadius: borderRadiuscircular(3.r),
          ),
          sizedboxWidth(10),
          Button(
            onPressed: () {
              Navigator.of(context).pop(false);
            },
            buttonName: "No",
            btnWidth: getWidth(0.23),
            btnHeight: getHeight(0.045),
            btnfontsize: 12.sp,
            borderRadius: borderRadiuscircular(3.r),
          ),
        ],
      );
    },
  );

  return showPopUp ?? false;
}
