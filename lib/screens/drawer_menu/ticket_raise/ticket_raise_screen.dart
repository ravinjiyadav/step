// ignore_for_file: prefer_const_constructors
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/screens/drawer_menu/ticket_raise/ticket_form_widgets.dart';
import 'package:step_app/screens/drawer_menu/ticket_raise/ticket_history_widget.dart';
import 'package:step_app/screens/drawer_menu/ticket_raise/ticket_raise_controller.dart';
import 'package:step_app/screens/drawer_menu/ticket_raise/ticket_tab_widget.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/image_utility.dart';
import 'package:step_app/widgets/appbars/common_appbar.dart';
import 'package:step_app/widgets/no_data_found.dart';

class TicketRaiseScreen extends StatelessWidget {
  TicketRaiseScreen({Key? key}) : super(key: key);

  final TicketRaiseController controller = Get.find();
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
        onTap: () {
          removeFocusTwo();
        },
        child: Scaffold(
            appBar: appbarOnlyTitleCenter("Help & Support",
                isBackBtnShow: true, centerTitle: false),
            body: SafeArea(
              child: Column(children: [
                Expanded(

                    child: Stack(children: [
                  Positioned(
                    bottom: 0.0,
                    child: SizedBox(
                      height: 198.h,
                      child: Image.asset(ImageUtility.commonFooterBgImg),
                    ),
                  ),
                  Obx(() => Padding(
                        padding: EdgeInsets.symmetric(horizontal: 16.h),
                        child: Column(
                          children: [
                            sizedboxheight(16),
                            tabbarCustomTicket(controller),
                            sizedboxheight(24),
                            Expanded(
                              child: Stack(
                                children: [
                                  controller.tabCurrentIndex.value == 0
                                      ? generateTicketFormWidget(controller)
                                      : ticketRaisedHistoryWidget(controller),
                                  controller.isLoading.value
                                      ? circleProgressIndCustomDialogBehv()
                                      : Container()
                                ],
                              ),
                            )
                          ],
                        ),
                      )),
                ])),




              ]),
            )));
  }
}
