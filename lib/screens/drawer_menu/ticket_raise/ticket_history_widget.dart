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
import 'package:step_app/widgets/graident_text.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/utilities/text_size_utility.dart';
import 'package:step_app/widgets/buttons/button.dart';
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

            // Container(
            //     // padding: EdgeInsets.all(8.w),
            //     // margin: EdgeInsets.only(top: 20.0),
            //     // decoration: BoxDecoration(
            //     //   border:
            //     //       Border.all(color: Colors.white.withValues(alpha: 0.2)),
            //     //   borderRadius: BorderRadius.circular(8.0),
            //     //   // gradient:
            //     //   //     LinearGradient(colors: ColorUtility.borderButtonColor)
            //     // ),
            //     margin: EdgeInsets.only(top: 20.h),
            //     // padding: EdgeInsets.all(8.w),
            //     decoration: BoxDecoration(
            //       color: ColorUtility.color050505,
            //       borderRadius: BorderRadius.circular(12.r),
            //       border:
            //           Border.all(color: Colors.white.withValues(alpha: 0.2)),
            //       //   borderRadius: BorderRadius.circular(8.0),
            //       // gradient:
            //       //     LinearGradient(colors: ColorUtility.borderButtonColor)
            //     ),
            //     child: ClipRRect(
            //         borderRadius: BorderRadius.circular(12.r),
            //         child: Theme(
            //             data: Theme.of(context)
            //                 .copyWith(dividerColor: Colors.transparent),
            //             child: ExpansionTile(
            //               iconColor: Colors.white,
            //               collapsedIconColor: Colors.white,
            //               backgroundColor: ColorUtility.color050505,
            //               collapsedBackgroundColor: ColorUtility.color050505,
            //               title:
            // titleTicketNumberData(
            //                 "Ticket Number: ",
            //                 data.ticketNumber.toString(),
            //                 "Status: ",
            //                 data.status.toString(),
            //                 isStatus: true,
            //                 textColor: data.isChatSupportClosed
            //                     ? Colors.red
            //                     : Colors.green,
            //               ),
            //               //  rowTitleValueDividerWidget(
            //               //     "Ticket Number",
            //               //     data.ticketNumber.toString(),
            //               //     "Status",
            //               //     data.status.toString(),
            //               //     isStatus: true,
            //               //     textColor: data.isChatSupportClosed
            //               //         ? Colors.red
            //               //         : Colors.green,
            //               //     dividerShow: false),
            //               children: [
            //                 Padding(
            //                   padding: EdgeInsets.symmetric(horizontal: 15.w),
            //                   child: Column(
            //                     crossAxisAlignment: CrossAxisAlignment.start,
            //                     children: [
            //                       rowTitleDateIcon(
            //                         data.title,
            //                         data.dateTime,
            //                       ),
            //                       // rowTitleValueDividerWidget(
            //                       //     "", data.title, "", ''),
            //                       // rowTitleValueDividerImageVideoWidget(
            //                       //     "Image", data.imageName, () {
            //                       //   Routes.imageViewerScreen(
            //                       //       data.imageWithBasUrl);
            //                       // }),
            //                       // rowTitleValueDividerImageVideoWidget(
            //                       //     "Video", data.videoName, () {
            //                       //   Routes.videoViewerScreen(
            //                       //       data.videoWithBaseUrl);
            //                       // }),
            //                       // SizedBox(
            //                       //   height: 10.h,
            //                       // ),
            //                       // rowTitleValueDividerWidget(
            //                       //     "Description", data.description, "", ""),
            //                       // rowTitleValueDividerWidget(
            //                       //     "", data.dateTime, "", ""),

            //                       // chatSupportBtn(controller, data),
            //                       // data.isChatSupportClosed
            //                       //     ? SizedBox()
            //                       //     : closeTicketBtn(controller, data),
            //                       SizedBox(
            //                         height: 15.h,
            //                       ),
            //                       rowChattnCloseTicketBtb(controller, data),
            //                       SizedBox(
            //                         height: 10.h,
            //                       )
            //                     ],
            //                   ),
            //                 )
            //               ],
            //             ))));
          }));
}

Widget rowTitleValueDividerImageVideoWidget(
    String titile1, String value1, Function()? onTap) {
  return value1 == '' || value1 == 'none'
      ? Container()
      : Column(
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
                                      fontSize: TextSizeUtility.textSize12.sp),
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
    padding: EdgeInsets.all(8.w),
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
     // controller.refreshPage();
    },
  );

  // Column(
  //   children: [
  //     TextButton(
  //       onPressed: () async {
  //         await Routes.chatScreen(data.ticketNumber, data.isChatSupportClosed);
  //         controller.refreshPage();
  //       },
  //       style: TextButton.styleFrom(
  //           padding: EdgeInsets.zero,
  //           minimumSize: const Size(50, 30),
  //           tapTargetSize: MaterialTapTargetSize.shrinkWrap,
  //           alignment: Alignment.centerLeft),
  //       child: Row(
  //         mainAxisAlignment: MainAxisAlignment.center,
  //         children: [
  //           // badgeIconChatWidget(),
  //           Icon(Icons.chat, size: 23.sp),
  //           sizedboxWidth(7),

  //           GradientText(
  //             'Chat',
  //             style: StyleUtility.soraRegular2F3034TextStyle
  //                 .copyWith(fontSize: 17.sp),
  //             gradient: const LinearGradient(colors: [
  //               Color(0xFF53CFD2),
  //               Color(0xFFC8219C),
  //               Color(0xFF5C65E1),
  //             ]),
  //           ),
  //           data.unreadMessages == '0'
  //               ? Container()
  //               : Text(
  //                   ' (${data.unreadMessages} - unread)',
  //                   style: StyleUtility.ts12white300Soro,
  //                 )
  //           // Text(
  //           //   'Chat Support',
  //           //   style: StyleUtility.soraRegular2F3034TextStyle
  //           //       .copyWith(
  //           //           foreground: Paint()
  //           //             ..shader = ColorUtility.linearGradientText,
  //           //           fontSize: TextSizeUtility.textSize18.sp),
  //           // ),
  //         ],
  //       ),
  //     ),
  //     Divider(
  //       color: ColorUtility.color999999.withValues(alpha: 0.20),
  //     ),
  //   ],
  // );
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

////////////Close Ticket Dialog Add
// Future<bool> closeTicketDialog(
//     TicketRaiseController controller, TicketRaisedHistoryModel data) async {
//   final showPopUp = await showDialog(
//     context: Get.context!,
//     builder: (BuildContext context) {
//       return AlertDialog(
//         backgroundColor: ColorUtility.bgColor,
//         titlePadding: EdgeInsets.all(22.h).copyWith(bottom: 5.h),
//         contentPadding: EdgeInsets.all(16.h),
//         shape: RoundedRectangleBorder(borderRadius: borderRadiuscircular(8.r)),
//         content: SizedBox(
//           width: double.infinity,
//           child: Row(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             mainAxisAlignment: MainAxisAlignment.start,
//             children: [
//               Expanded(
//                 child: Text("Are you sure you want to close the ticket?",
//                     textAlign: TextAlign.center,
//                     style: StyleUtility.ts14white400Soro),
//               ),
//             ],
//           ),
//         ),
//         actionsAlignment: MainAxisAlignment.center,
//         actions: <Widget>[
//           Button(
//             onPressed: () async {
//               Get.back();
//               await controller.closeTicketApi(data.ticketNumber);
//               controller.refreshPage();
//             },
//             buttonName: AppStrings.buttonYes,
//             btnWidth: getWidth(0.23),
//             btnHeight: getHeight(0.045),
//             btnfontsize: 12.sp,
//             borderRadius: borderRadiuscircular(3.r),
//           ),
//           sizedboxWidth(10),
//           Button(
//             onPressed: () {
//               Navigator.of(context).pop(false);
//             },
//             buttonName: AppStrings.buttonNo,
//             btnWidth: getWidth(0.23),
//             btnHeight: getHeight(0.045),
//             btnfontsize: 12.sp,
//             borderRadius: borderRadiuscircular(3.r),
//           ),
//         ],
//       );
//     },
//   );
//
//   return showPopUp ?? false;
// }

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
