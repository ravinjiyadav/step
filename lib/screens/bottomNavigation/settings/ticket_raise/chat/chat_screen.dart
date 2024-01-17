import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:step_app/screens/bottomNavigation/settings/ticket_raise/chat/chat_controller.dart';
import 'package:step_app/screens/bottomNavigation/settings/ticket_raise/chat/chat_textfield_widget.dart';
import 'package:step_app/screens/bottomNavigation/settings/ticket_raise/chat/chat_widget.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/widgets/appbars/common_appbar.dart';

class ChatScreen extends StatelessWidget {
  ChatScreen({Key? key}) : super(key: key);
  final ChatController controller = Get.find();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorUtility.bgColor,
      appBar: appbarOnlyTitleCenter("Chat Support",
          isBackBtnShow: true, centerTitle: false),
      body: Column(
        children: [
          Obx(
            () => controller.isLoading1.value
                ? const LinearProgressIndicator(
                    color: ColorUtility.color5C65E1,
                  )
                : Container(),
          ),
          messageViewBox(controller, controller.messageList),
          sizedboxheight(10),
          messageTipingTextfield(controller),
          sizedboxheight(Platform.isAndroid ? 10 : 25),
        ],
      ),
    );
  }
}
