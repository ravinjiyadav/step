
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:step_app/screens/bottomNavigation/dashboard/dashboard_screen_provider.dart';
import 'package:step_app/utilities/circular_progress_bar.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/style_utility.dart';

class StepProgressWidget extends StatelessWidget {
  final DashBoardScreenProvider provider;

  const StepProgressWidget(
      this.provider, {
        super.key,
      });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 227.sp,
      width: 227.sp,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient:
        LinearGradient(colors: ColorUtility.borderButtonColor20opacity),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // testWidget(20),
          CustomPaint(
            foregroundPainter: MyPainter(
                lineColor: Colors.transparent,
                completeColor: ColorUtility.circleGradientColor,
                //  completePercent: 80,
                completePercent: provider.valueForCircularProgress,
                //  completePercent: 100,
                width: 8.0.sp),
            child: Container(
              margin: EdgeInsets.all(3.sp),
              width: 176.sp,
              height: 176.sp,
              decoration: BoxDecoration(
                  color: Colors.white, borderRadius: borderRadiuscircular(100)),
              child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        provider.totalSteps > 10000
                            ? "10000"
                            : provider.totalSteps < 0
                            ? "0"
                            : "${provider.totalSteps}",
                        style: StyleUtility.ts24white600SoroFBF8FF
                            .copyWith(color: ColorUtility.color0D0D0E),
                      ),
                      sizedboxheight(5),
                      Text(
                        // "/10,000",
                        "/${provider.dashboardDataModel?.data?.maxSteps ?? "10000"}",
                        style: StyleUtility.ts16white400SoroFBF8FF
                            .copyWith(color: ColorUtility.color2F3034),
                      ),
                      sizedboxheight(10),
                      Text(
                        (10000 - provider.totalSteps) >= 0
                            ? "${10000 - provider.totalSteps} Steps Left"
                            : "0 Steps Left",
                        style: StyleUtility.ts12white400Soro
                            .copyWith(color: ColorUtility.color2F3034),
                      )
                    ],
                  )),
            ),
          ),
        ],
      ),
    );
  }
}