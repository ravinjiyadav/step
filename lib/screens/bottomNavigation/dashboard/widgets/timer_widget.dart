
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
      children: [
        containerTimer(
            provider.walkHours.toString(), ColorUtility.color0D0D0E, "Hours"),
        sizedboxGetwidth(0.04),
        containerTimer(provider.walkMinutes.toString(),
            ColorUtility.color0D0D0E, "Minute"),
        sizedboxGetwidth(0.04),
        containerTimer(
            provider.walkSeconds.toString(), ColorUtility.color20CA3B, "Second")
      ],
    );
  }
}

Widget containerTimer(text, color, textName) {
  return Column(
    children: [
      Container(
        alignment: Alignment.center,
        width: 48.w,
        height: 48.h,
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8.0),
            color: ColorUtility.colorDBDBDB),
        child: Text(
          text,
          style: StyleUtility.soraRegular2F3034TextStyle
              .copyWith(color: color, fontSize: TextSizeUtility.textSize24),
        ),
      ),
      sizedboxGetheight(0.02),
      Text(
        textName,
        style: StyleUtility.soraRegular2F3034TextStyle.copyWith(
            color: ColorUtility.colorE8E8E8,
            fontSize: TextSizeUtility.textSize14),
      )
    ],
  );
}