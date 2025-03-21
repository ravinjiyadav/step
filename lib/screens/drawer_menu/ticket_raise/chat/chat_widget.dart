// ignore_for_file: prefer_const_constructors, avoid_print, prefer_const_literals_to_create_immutables
import 'package:flutter/material.dart';
import 'package:flutter_linkify/flutter_linkify.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/models/chat_message_model.dart';
import 'package:step_app/routes/app_routes.dart';
import 'package:step_app/screens/drawer_menu/ticket_raise/chat/chat_controller.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:url_launcher/url_launcher.dart';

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
                  // message.me == false
                  //     ? Container(
                  //         constraints: BoxConstraints(maxWidth: getWidth(0.8)),
                  //         margin: EdgeInsets.only(
                  //           bottom: 10.h,
                  //         ),
                  //         child:
                  //             Image.asset(ImageUtility.walkersLoyaltyProgram))
                  //     : SizedBox(),

                  message.me == false &&
                          message.file != "" &&
                          message.isFile == 1
                      ? GestureDetector(
                          onTap: () {
                            Routes.imageViewerScreen(message.file);
                          },
                          child: Container(
                              constraints:
                                  BoxConstraints(maxWidth: getWidth(0.8)),
                              margin: EdgeInsets.only(
                                bottom: 10.h,
                              ),
                              decoration: BoxDecoration(
                                  borderRadius: borderRadiuscircular(6.r)),
                              child: cachedNetworkImageCustom(message.file,
                                  fit: true)),
                        )
                      : SizedBox(),

                  message.message != ""
                      ? Container(
                          constraints: BoxConstraints(maxWidth: getWidth(0.8)),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12.r),
                            gradient: message.me
                                ? LinearGradient(colors: [
                                    ColorUtility.color5C65E1,
                                    ColorUtility.colorC8219C,
                                  ])
                                : LinearGradient(colors: [
                                    ColorUtility.color53CFD2
                                        .withValues(alpha: 0.8),
                                    ColorUtility.color5C65E1,
                                  ]),
                          ),
                          padding: EdgeInsets.all(10),
                          // child: SelectableText(
                          //   message.message,
                          //   style: TextStyle(fontSize: 15),
                          // )),
                          child: Theme(
                            data: ThemeData(
                                textSelectionTheme:
                                    const TextSelectionThemeData(
                              selectionColor: Colors.blueAccent,
                              // selectionHandleColor: Colors.black,
                            )),
                            child: SelectableLinkify(
                              contextMenuBuilder: (context, editableTextState) {
                                return AdaptiveTextSelectionToolbar.buttonItems(
                                  anchors: editableTextState.contextMenuAnchors,
                                  buttonItems: <ContextMenuButtonItem>[
                                    ContextMenuButtonItem(
                                      onPressed: () {
                                        editableTextState.copySelection(
                                            SelectionChangedCause.toolbar);
                                      },
                                      type: ContextMenuButtonType.copy,
                                    ),
                                    ContextMenuButtonItem(
                                      onPressed: () {
                                        editableTextState.selectAll(
                                            SelectionChangedCause.toolbar);
                                      },
                                      type: ContextMenuButtonType.selectAll,
                                    ),
                                  ],
                                );
                              },
                              onOpen: (LinkableElement link) async {
                                if (!await launchUrl(Uri.parse(link.url))) {
                                  throw Exception(
                                      'Could not launch ${link.url}');
                                }
                              },
                              text: message.message,
                              style: TextStyle(
                                fontSize: 15,
                              ),
                              linkStyle: TextStyle(
                                  fontSize: 15.sp,
                                  color: Colors.white,
                                  decoration: TextDecoration.underline,
                                  decorationColor: Colors.white,
                                  decorationThickness: 1.5.sp),
                              options: LinkifyOptions(humanize: false),
                            ),
                          ))
                      : SizedBox(),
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
