// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/models/ticket_raised_history_model.dart';
import 'package:step_app/routes/app_routes.dart';
import 'package:step_app/screens/drawer_menu/ticket_raise/chat/chat_textfield_widget.dart';
import 'package:step_app/screens/drawer_menu/ticket_raise/ticket_raise_controller.dart';
import 'package:step_app/utilities/app_strings.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/common_alert_dialog.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/image_utility.dart';
import 'package:step_app/widgets/buttons/custom_button.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/utilities/text_size_utility.dart';
import 'package:step_app/widgets/no_data_found.dart';

Widget ticketRaisedHistoryWidget(TicketRaiseController controller) {
  return Obx(() => controller.ticketRaisedHistoryList.isEmpty
      ? noDataFound(topPadding: 20.h)
      : ListView.builder(
          itemCount: controller.ticketRaisedHistoryList.length,
          shrinkWrap: true,
          itemBuilder: (context, i) {
            TicketRaisedHistoryModel data =
                controller.ticketRaisedHistoryList[i];
            return CustomExpansionTileTicket(
              ticketNumber: data.ticketNumber.toString(),
              status: data.status.toString(),
              title: data.title,
              date: data.dateTime,
              isClosed: data.isChatSupportClosed,
              content: rowChattnCloseTicketBtb(controller, data),
            );
          }));
}

Widget rowTitleValueDividerImageVideoWidget(
    String titile1, String value1, Function()? onTap) {
  return value1 == '' || value1 == 'none'
      ? Container()
      : Padding(
          padding: EdgeInsets.symmetric(horizontal: 12.w),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  titile1 == "" ||
                          value1 == "none" ||
                          value1 == "" ||
                          value1 == "null"
                      ? Container()
                      : Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                titile1,
                                style: StyleUtility.soraRegular2F3034TextStyle
                                    .copyWith(
                                        color: ColorUtility.color999999,
                                        fontSize:
                                            TextSizeUtility.textSize12.sp),
                              ),
                              SizedBox(
                                height: 7.h,
                              ),
                              GestureDetector(
                                onTap: onTap,
                                child: Text(
                                  value1,
                                  style: StyleUtility.soraRegular2F3034TextStyle
                                      .copyWith(
                                          decoration: TextDecoration.underline,
                                          decorationColor: Colors.white,
                                          color: ColorUtility.colorFBF8FF,
                                          fontSize:
                                              TextSizeUtility.textSize14.sp),
                                ),
                              ),
                            ],
                          ),
                        ),
                  sizedboxWidth(40),
                  InkWell(
                      onTap: onTap,
                      child: Text(
                        'Show',
                        style: StyleUtility.soraRegular2F3034TextStyle.copyWith(
                            decoration: TextDecoration.underline,
                            decorationColor: ColorUtility.color5C65E1,
                            color: ColorUtility.color5C65E1,
                            fontSize: TextSizeUtility.textSize14.sp),
                      )),
                ],
              ),
              SizedBox(
                height: 8.h,
              )
            ],
          ),
        );
}

Widget rowTitleValueDividerWidget(
  String titile1,
  String value1,
  String titile2,
  String value2, {
  Color textColor = ColorUtility.colorFBF8FF,
  bool isStatus = false,
}) {
  return Padding(
    padding: EdgeInsets.all(12.w),
    child: Column(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    titile1,
                    style: StyleUtility.soraRegular999999TextStyle
                        .copyWith(fontSize: TextSizeUtility.textSize12.sp),
                  ),
                  SizedBox(
                    height: 7.h,
                  ),
                  GestureDetector(
                    onTap: () {},
                    child: Text(
                      value1,
                      style: StyleUtility.soraSemiBoldD0D0D0TextStyle
                          .copyWith(fontSize: TextSizeUtility.textSize12.sp),
                    ),
                  ),
                ],
              ),
            ),
            titile2 == ""
                ? Container()
                : Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          titile2,
                          style: StyleUtility.soraRegular2F3034TextStyle
                              .copyWith(
                                  color: ColorUtility.color999999,
                                  fontSize: TextSizeUtility.textSize12.sp),
                        ),
                        SizedBox(
                          height: 7.h,
                        ),
                        Text(
                          value2,
                          textAlign: TextAlign.end,
                          style: StyleUtility.soraRegular2F3034TextStyle
                              .copyWith(
                                  color: isStatus
                                      ? textColor
                                      : ColorUtility.colorFBF8FF,
                                  fontSize: TextSizeUtility.textSize14.sp),
                        ),
                      ],
                    ),
                  )
          ],
        ),
        // dividerShow == false
        //     ? Container()
        //     : Divider(
        //         color: ColorUtility.color999999.withValues(alpha: 0.20),
        //       ),

        SizedBox(
          height: 8.h,
        )
      ],
    ),
  );
}

Widget rowChattnCloseTicketBtb(
    TicketRaiseController controller, TicketRaisedHistoryModel data) {
  return Row(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      Expanded(child: chatSupportBtn(controller, data)),
      data.isChatSupportClosed
          ? SizedBox()
          : SizedBox(
              width: 10.w,
            ),
      data.isChatSupportClosed
          ? SizedBox()
          : Expanded(child: closeTicketBtn(controller, data)),
    ],
  );
}

// chat support btn
Widget chatSupportBtn(
    TicketRaiseController controller, TicketRaisedHistoryModel data) {
  return CustomButton(
    buttonText: "Chat",
    height: 32.h,
    fontsize: 14.sp,
    image: ImageUtility.chatIcon,
    badge: data.unreadMessages == '0' ? false : true,
    badgeCount: data.unreadMessages == '0' ? '' : data.unreadMessages,
    onTap: () async {
      await Routes.chatScreen(
          data.ticketNumber,
          data.isChatSupportClosed,
          data.description,
          data.imageName,
          data.videoName,
          data.imageWithBasUrl,
          data.videoWithBaseUrl);
      controller.refreshPage();
    },
  );
}

// chat support btn
Widget closeTicketBtn(
    TicketRaiseController controller, TicketRaisedHistoryModel data) {
  return GestureDetector(
    onTap: () async {
      await closeTicketDialog(controller, data);
    },
    child: Container(
      height: 32.h,
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8.r),
          border: Border.all(
              color: ColorUtility.colorEA2122.withValues(alpha: 0.50),
              width: 1)),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.close,
            size: 23.sp,
            color: ColorUtility.colorFC2E2E,
          ),
          Text(
            'Close Ticket',
            style: StyleUtility.soraRegular2F3034TextStyle
                .copyWith(fontSize: 14.sp, color: ColorUtility.colorFC2E2E),
          ),
        ],
      ),
    ),
  );
}

Future<bool> closeTicketDialog(
    TicketRaiseController controller, TicketRaisedHistoryModel data) async {
  final showPopUp = await CommonAlertDialog.showDialogCommonWithBoolValue(
    "Are you sure you want to close the ticket?",
    AppStrings.buttonYes,
    AppStrings.buttonNo,
    () async {
      // Navigator.of(Get.context!).pop(true);

      Get.back();
      await controller.closeTicketApi(data.ticketNumber);
      controller.refreshPage();
    },
  );

  return showPopUp ?? false;
}
