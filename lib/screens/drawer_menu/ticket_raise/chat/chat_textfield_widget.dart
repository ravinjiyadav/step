// ignore_for_file: prefer_const_constructors
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/screens/drawer_menu/ticket_raise/chat/chat_controller.dart';
import 'package:step_app/utilities/app_strings.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/image_utility.dart';
import 'package:step_app/utilities/style_utility.dart';

Widget messageTipingTextfield(ChatController controller) {
  return Obx(() => controller.isChatSupportClosed.value
      ? Padding(
          padding:
              EdgeInsets.only(left: 10.w, right: 10.w, bottom: 15.h, top: 10.h),
          child: Text(
            'Ticket Closed',
            textAlign: TextAlign.center,
            style: StyleUtility.inputTextStyle,
          ),
        )
      : Container(
          margin: EdgeInsets.only(left: 10.w, right: 10.w),
          decoration: BoxDecoration(
              border: borderCustom(), borderRadius: borderRadiuscircular(10.r)),
          // padding: EdgeInsets.only(
          //   left: 10.h,
          //   right: 10.h,
          //   top: 5.h
          // ),
          child: typingTextField(controller)));
}

Widget typingTextField(ChatController controller) {
  return TextFormField(
    controller: controller.messageController,
    textAlign: TextAlign.start,
    style: StyleUtility.ts14white400Soro,
    textAlignVertical: TextAlignVertical.center,
    decoration: InputDecoration(
        contentPadding: EdgeInsets.symmetric(horizontal: 10.sp, vertical: 7.sp),
        fillColor: Colors.transparent,
        hintStyle: StyleUtility.ts14white400Soro,
        hintText: AppStrings.hintTypeAMessage,
        border: InputBorder.none,
        suffixIcon: InkWell(
          onTap: () async {
            await controller.sendChatMessageApi();
          },
          child: Container(
            height: 35.h,
            width: 35.h,
            margin: EdgeInsets.only(
                top: 10.h, bottom: 10.h, right: 10.h, left: 10.h),
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(18.0.r),
                gradient: const LinearGradient(
                    colors: ColorUtility.blueGradientColor)),
            child: Image.asset(ImageUtility.sendIcon),

            //  RotationTransition(
            //   turns: AlwaysStoppedAnimation(300 / 360),
            //   child: Icon(
            //     Icons.send,
            //     size: 20.sp,
            //     color: Colors.white,
            //   ),
            // ),
          ),
        )),
  );
}
