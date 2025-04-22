import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/routes/app_routes.dart';
import 'package:step_app/screens/drawer_menu/ticket_raise/chat/chat_controller.dart';
import 'package:step_app/screens/drawer_menu/ticket_raise/chat/chat_textfield_widget.dart';
import 'package:step_app/screens/drawer_menu/ticket_raise/chat/chat_widget.dart';
import 'package:step_app/screens/drawer_menu/ticket_raise/ticket_history_widget.dart';
import 'package:step_app/screens/drawer_menu/ticket_raise/ticket_raise_controller.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/widgets/appbars/common_appbar.dart';

class ChatScreen extends StatefulWidget {
  ChatScreen({Key? key}) : super(key: key);

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final ChatController controller = Get.find();

  @override
  void initState() {
    super.initState();
    controller.refreshPage();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: ColorUtility.bgColor,
        appBar: appbarOnlyTitleCenter("Support Chatbox",
            isBackBtnShow: true, centerTitle: false),
        body: Obx(
          () => controller.isLoading1.value
              ? const LinearProgressIndicator(
                  color: ColorUtility.color5C65E1,
                )
              : Column(
                  children: [
                    Expanded(
                      child: SingleChildScrollView(
                        child: Padding(
                          padding: EdgeInsets.all(8.w),
                          child: Column(
                            children: [
                              rowTitleValueDividerWidget("Description",
                                  controller.description.value, "", ""),
                              rowTitleValueDividerImageVideoWidget(
                                  "Image", controller.image.value, () {
                                Routes.imageViewerScreen(
                                    controller.imageUrl.value);
                              }),
                              rowTitleValueDividerImageVideoWidget(
                                  "Video", controller.video.value, () {
                                Routes.videoViewerScreen(
                                    controller.videoUrl.value);
                              }),
                              messageViewBox(
                                  controller, controller.messageList),
                              sizedboxheight(10),
                            ],
                          ),
                        ),
                      ),
                    ),
                    // sizedboxheight(10),
                    // ticketClosedContainer(controller.messageList.first.status),
                    Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: 8.w,
                      ),
                      child: messageTipingTextfield(controller),
                    ),
                    sizedboxheight(Platform.isAndroid ? 10 : 25),
                  ],
                ),
        ));
  }
}
