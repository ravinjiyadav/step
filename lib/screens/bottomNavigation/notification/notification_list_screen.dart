import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/image_utility.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/widgets/appbars/common_appbar.dart';

class NotificationListScreen extends StatelessWidget {
  const NotificationListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: appbarOnlyTitleCenterBackgroundColorBlack("Notification",
          centerTitle: false, isBackBtnShow: true),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: Column(
          children: [
            Expanded(
                child: ListView.builder(
                    itemCount: 10,
                    shrinkWrap: true,
                    itemBuilder: (context, i) {
                      return Container(
                        color: i % 2 == 0 ? ColorUtility.color1D1D1E :Colors.black,
                        child: Column(
                          children: [
                            SizedBox(
                              height: 14.h,
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                SizedBox(
                                  width: 40.w,
                                  child: Image.asset(
                                      ImageUtility.userProfileIicon),
                                ),
                                sizedboxWidth(10.w),
                                Expanded(
                                    child: Text(
                                  "You have received 10MNT from basic challenge",
                                  style: StyleUtility
                                      .soraSemiBoldFBF8FFTextStyle
                                      .copyWith(
                                          fontSize: 14.sp,
                                          fontWeight: FontWeight.w400),
                                )),
                              ],
                            ),
                            SizedBox(
                              height: 12.h,
                            ),
                            Divider(
                              height: 1,
                              color: ColorUtility.color999999.withOpacity(0.50),
                              thickness: 1.0,
                            )
                          ],
                        ),
                      );
                    }))
          ],
        ),
      ),
    );
  }
}
