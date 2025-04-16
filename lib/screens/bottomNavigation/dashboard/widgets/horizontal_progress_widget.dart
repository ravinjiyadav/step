import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:getwidget/components/progress_bar/gf_progress_bar.dart';
import 'package:getwidget/types/gf_progress_type.dart';
import 'package:step_app/screens/bottomNavigation/dashboard/dashboard_screen_provider.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/style_utility.dart';

class HorizontalProgressWidget extends StatelessWidget {
  final DashBoardScreenProvider provider;

  const HorizontalProgressWidget({
    super.key,
    required this.provider,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        GFProgressBar(
          padding: EdgeInsets.only(right: 61.w, left: 61.w),
          percentage: provider.valueForHorizontalProgress,
          fromRightToLeft: false,
          lineHeight: 7.0,
          // circleWidth: 7.0,
          onProgressChanged: (val) {},
          radius: 180,
          type: GFProgressType.linear,
          backgroundColor: ColorUtility.color434343,
          linearGradient: LinearGradient(
            colors: ColorUtility.blueGradientColor,
            // begin:
          ),
        ),
        SizedBox(
          height: 7.h,
        ),
        Padding(
          padding: const EdgeInsets.only(right: 61.0),
          child: Align(
            alignment: Alignment.centerRight,
            child: Text(
              "6 Hours",
              // "${provider.walkHours} Hours",
              style: StyleUtility.ts14white400Soro
                  .copyWith(color: ColorUtility.colorE8E8E8),
            ),
          ),
        ),
      ],
    );
  }
}
