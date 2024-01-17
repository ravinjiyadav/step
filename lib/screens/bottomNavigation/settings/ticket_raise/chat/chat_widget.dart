// ignore_for_file: prefer_const_constructors, avoid_print, prefer_const_literals_to_create_immutables
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/models/chat_message_model.dart';
import 'package:step_app/screens/bottomNavigation/settings/ticket_raise/chat/chat_controller.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/style_utility.dart';

Widget messageViewBox(
    ChatController controller, RxList<ChatMessageModel> messageList) {
  return Obx(() {
    return Expanded(
      child: ListView.builder(
        controller: controller.messageListScrollController,
        itemCount: messageList.length,
        shrinkWrap: true,
        padding: EdgeInsets.only(top: 10.sp, bottom: 10.sp),
        itemBuilder: (context, index) {
          ChatMessageModel message = messageList[index];
          return Container(
            padding: EdgeInsets.only(
                left: 14.sp, right: 14.sp, top: 10.sp, bottom: 10.sp),
            child: Align(
              alignment: (message.me ? Alignment.topRight : Alignment.topLeft),
              child: Column(
                crossAxisAlignment: (message.me
                    ? CrossAxisAlignment.end
                    : CrossAxisAlignment.start),
                children: [
                  Container(
                      constraints: BoxConstraints(maxWidth: getWidth(0.8)),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12.r),
                        gradient: message.me
                            ? LinearGradient(colors: [
                                ColorUtility.color5C65E1,
                                ColorUtility.colorC8219C,
                              ])
                            : LinearGradient(colors: [
                                ColorUtility.color53CFD2.withOpacity(0.8),
                                ColorUtility.color5C65E1,
                              ]),
                      ),
                      padding: EdgeInsets.all(10),
                      child: Text(
                        message.message,
                        style: TextStyle(fontSize: 15),
                      )),
                  sizedboxheight(5.0),
                  Text(
                    message.datetime,
                    style: StyleUtility.ts12white400Soro,
                  )
                ],
              ),
            ),
          );
        },
      ),
    );
  });
}
