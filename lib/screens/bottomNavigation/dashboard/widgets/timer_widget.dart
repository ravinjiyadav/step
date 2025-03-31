import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:step_app/screens/bottomNavigation/dashboard/dashboard_screen_provider.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/utilities/text_size_utility.dart';

class TimerWidget extends StatelessWidget {
  final DashBoardScreenProvider provider;

  const TimerWidget(
    this.provider, {
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        containerTimer(
            provider.walkHours.toString(), ColorUtility.color0D0D0E, "Hours"),
        separator(),
        containerTimer(provider.walkMinutes.toString(),
            ColorUtility.color0D0D0E, "Minute"),
        separator(),
        containerTimer(
            provider.walkSeconds.toString(), ColorUtility.color20CA3B, "Second")
      ],
    );
  }
}

Widget separator() {
  return Padding(
    padding: EdgeInsets.symmetric(horizontal: 5.w),
    child: Text(
      ":",
      style: StyleUtility.soraSemiBoldWhiteTextStyle
          .copyWith(fontSize: TextSizeUtility.textSize28.sp),
    ),
  );
}

Widget containerTimer(text, color, textName) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.center,
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      Text(
        text.padLeft(2, '0'),
        style: StyleUtility.soraSemiBoldWhiteTextStyle
            .copyWith(fontSize: TextSizeUtility.textSize28.sp),
      ),
      SizedBox(
        height: 2.h,
      ),
      Text(
        textName,
        style: StyleUtility.soraRegularE8E8E8TextStyle
            .copyWith(fontSize: TextSizeUtility.textSize12.sp),
      )
    ],
  );
}
