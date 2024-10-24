// ignore_for_file: prefer_const_constructors
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/utilities/text_size_utility.dart';
import 'package:step_app/widgets/appbars/common_appbar.dart';

class TicketTermConditionScreen extends StatelessWidget {
  const TicketTermConditionScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: appbarOnlyTitleCenter("Terms & Conditions",
            centerTitle: false, isBackBtnShow: true),
        body: Padding(
          padding: EdgeInsets.only(left: 16.w, right: 16.w, bottom: 25.h),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  height: 15.h,
                ),
                Text(
                  "Ticket Raise Rule :-",
                  style: StyleUtility.soraRegularWhiteTextStyle.copyWith(
                      fontSize: TextSizeUtility.textSize16.sp,
                      fontWeight: FontWeight.w400),
                ),
                SizedBox(
                  height: 15.h,
                ),
                ticketRuleText(
                    "1. All tickets awaiting user response will be automatically closed after 24 hours of user inactivity."),
                SizedBox(
                  height: 7.h,
                ),
                ticketRuleText(
                    "2. Please avoid creating duplicate or multiple tickets for the same issue, as they will be automatically closed."),
                SizedBox(
                  height: 7.h,
                ),
                ticketRuleText(
                    "3. Only technical issue tickets will be addressed and resolved by the support team. Kindly ensure that each ticket provides complete details of the technical problem faced in the app. Non-technical matters like LDP or general inquiries will not be handled through support tickets."),
                SizedBox(
                  height: 15.h,
                ),
              ],
            ),
          ),
        ));
  }

  Widget ticketRuleText(String title) {
    return Text(
      title,
      style: StyleUtility.soraRegularWhiteTextStyle.copyWith(
          fontSize: TextSizeUtility.textSize14.sp, fontWeight: FontWeight.w400),
    );
  }
}
