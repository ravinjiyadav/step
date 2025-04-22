// ignore_for_file: prefer_const_constructors
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/screens/drawer_menu/ticket_raise/chat/chat_controller.dart';
import 'package:step_app/screens/drawer_menu/ticket_raise/ticket_history_widget.dart';
import 'package:step_app/utilities/app_strings.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/image_utility.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/utilities/text_size_utility.dart';

Widget messageTipingTextfield(ChatController controller) {
  return Obx(() => controller.isLoading1.value
      ? Container()
      : controller.isChatSupportClosed.value ||
              controller.messageList[0].status == 1
          ? Container(
              padding: EdgeInsets.all(8.w),
              margin: EdgeInsets.only(left: 10.w, right: 10.w),
              width: getWidth(),
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8.w),
                  border: Border.all(
                      color: ColorUtility.whiteColor.withValues(alpha: 0.4),
                      width: 1)),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.close,
                    color: ColorUtility.colorFBF8FF,
                  ),
                  SizedBox(
                    width: 8.w,
                  ),
                  Text(
                    'This ticket is now closed.',
                    textAlign: TextAlign.center,
                    style: StyleUtility.inputTextStyle,
                  ),
                ],
              ),
            )

          // Padding(
          //     padding:
          //         EdgeInsets.only(left: 10.w, right: 10.w, bottom: 15.h, top: 10.h),
          //     child: Text(
          //       'Ticket Closed',
          //       textAlign: TextAlign.center,
          //       style: StyleUtility.inputTextStyle,
          //     ),
          //   )
          : Container(
              margin: EdgeInsets.only(left: 10.w, right: 10.w),
              decoration: BoxDecoration(
                  border: borderCustom(),
                  borderRadius: borderRadiuscircular(10.r)),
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

class CustomExpansionTileTicket extends StatefulWidget {
  final String ticketNumber;
  final String status;
  final String title;
  final String date;
  final Widget content;
  final bool isClosed;

  const CustomExpansionTileTicket({
    Key? key,
    required this.ticketNumber,
    required this.status,
    required this.title,
    required this.date,
    required this.content,
    this.isClosed = false,
  }) : super(key: key);

  @override
  State<CustomExpansionTileTicket> createState() => _CustomExpansionTileState();
}

class _CustomExpansionTileState extends State<CustomExpansionTileTicket> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    final statusColor = widget.isClosed ? Colors.red : Colors.green;

    return Container(
        margin: EdgeInsets.only(top: 16.h),
        decoration: BoxDecoration(
          color: const Color(0xFF0A0A0A),
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(color: Colors.white.withOpacity(0.1)),
        ),
        child: Column(children: [
          GestureDetector(
            onTap: () => setState(() => _expanded = !_expanded),
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 14.h),
              decoration: BoxDecoration(
                color: _expanded
                    ? ColorUtility.color5383D2.withAlpha(20)
                    : ColorUtility.color000000,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(12.r),
                  topRight: Radius.circular(12.r),
                  bottomLeft: Radius.circular(_expanded ? 0 : 12.r),
                  bottomRight: Radius.circular(_expanded ? 0 : 12.r),
                ),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      "Ticket Number: ${widget.ticketNumber}",
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 10.sp,
                      ),
                    ),
                  ),
                  Text("Status: ",
                      style: TextStyle(color: Colors.white, fontSize: 10.sp)),
                  Text(widget.status,
                      style: TextStyle(color: statusColor, fontSize: 12.sp)),
                  SizedBox(width: 6.w),
                  Container(
                    width: 24.w,
                    height: 24.w,
                    decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: LinearGradient(
                            colors: ColorUtility.blueGradientColor)),
                    child: Icon(
                      _expanded
                          ? Icons.keyboard_arrow_up
                          : Icons.keyboard_arrow_down,
                      color: Colors.white,
                      size: 20.sp,
                    ),
                  ),
                ],
              ),
            ),
          ),
          if (_expanded)
            Container(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
              decoration: BoxDecoration(
                color: ColorUtility.color000000,
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(12.r),
                  bottomRight: Radius.circular(12.r),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.title,
                    style: StyleUtility.soraRegular999999TextStyle.copyWith(
                        fontSize: TextSizeUtility.textSize14.sp,
                        color: ColorUtility.colorD0D0D0),
                  ),
                  SizedBox(
                    height: 12.h,
                  ),
                  Row(
                    children: [
                      SizedBox(
                        width: 20.w,
                        child: Image.asset(
                          ImageUtility.calenderIcon,
                          color: ColorUtility.colorFBF8FF,
                        ),
                      ),
                      SizedBox(
                        width: 5.w,
                      ),
                      Text(
                        widget.date,
                        style: StyleUtility.soraRegular999999TextStyle.copyWith(
                            fontSize: TextSizeUtility.textSize11.sp,
                            color: ColorUtility.colorD0D0D0),
                      ),
                    ],
                  ),
                  SizedBox(height: 12.h),
                  widget.content,
                ],
              ),
            )
        ]));
  }
}
