import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:step_app/screens/bottomNavigation/dashboard/dashboard_screen_provider.dart';
import 'package:step_app/utilities/circular_progress_bar.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/image_utility.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/utilities/text_size_utility.dart';

class StepProgressWidget extends StatelessWidget {
  final DashBoardScreenProvider provider;

  const StepProgressWidget(
    this.provider, {
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        // Transform.rotate(
        //   angle: 1.14159, // 180 degrees (π radians)
        //   child: ImageFiltered(
        //     imageFilter: ImageFilter.blur(sigmaX: 40, sigmaY: 40), // 20px Blur
        //     child: Container(
        //       alignment: Alignment.bottomCenter,
        //       child: Image.asset(
        //         ImageUtility.dashboardBgGif,
        //         height: 290.h,
        //         fit: BoxFit.contain,
        //       ),
        //     ),
        //   ),
        // ),

        Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // testWidget(20),
            SizedBox(
              height: 35.h,
            ),
            Stack(
              alignment: Alignment.center,
              children: [
                Container(
                  //  margin: EdgeInsets.all(3.sp),
                  // width: 176.sp,
                  // height: 176.sp,
                  width: 212.sp,
                  height: 212.sp,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white.withValues(alpha: 1.3),
                  ),
                ),
                CustomPaint(
                  foregroundPainter: MyPainter(
                      lineColor: Colors.transparent,
                      // completeColor: ColorUtility.circleGradientColor,
                      completeColor: ColorUtility.blueGradientColor,
                      //  completePercent: provider.valueForCircularProgress,
                      //  completePercent: 20,
                      completePercent: provider.valueForCircularProgress > 0.1
                          ? provider.valueForCircularProgress
                          : 0.1,
                      width: 10.0.sp),
                  child: Container(
                    margin: EdgeInsets.all(3.sp),
                    // width: 176.sp,
                    // height: 176.sp,
                    width: 201.sp,
                    height: 201.sp,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.black,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.white.withValues(alpha: 0.50),
                          blurRadius: 10,
                          spreadRadius: 2,
                          offset:
                              const Offset(0, 4), // changes position of shadow
                        ),
                      ],
                    ),
                    child: Center(
                        child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset(
                          ImageUtility.walkUserIcon,
                          width: 24,
                        ),
                        SizedBox(
                          height: 10.h,
                        ),
                        Text(
                          provider.totalSteps > 10000
                              ? "10000"
                              : provider.totalSteps < 0
                                  ? "0"
                                  : "${provider.totalSteps}",
                          style: StyleUtility.ts24white600SoroFBF8FF.copyWith(
                              fontSize: TextSizeUtility.textSize28.sp),
                        ),
                        // sizedboxheight(5),
                        // Text(
                        //   // "/10,000",
                        //   "/${provider.dashboardDataModel?.data?.maxSteps ?? "10000"}",
                        //   style: StyleUtility.ts16white400SoroFBF8FF
                        //       .copyWith(
                        //       fontSize: TextSizeUtility.textSize16.sp
                        //   ),
                        // ),
                        SizedBox(
                          height: 8.h,
                        ),
                        Text(
                          (10000 - provider.totalSteps) >= 0
                              ? "${10000 - provider.totalSteps} Steps Left"
                              : "0 Steps Left",
                          style: StyleUtility.ts12white400Soro.copyWith(
                              fontSize: TextSizeUtility.textSize14.sp,
                              color: Colors.white.withValues(alpha: 0.5)),
                        )
                      ],
                    )),
                  ),
                ),
              ],
            ),

            SizedBox(
              height: 25.h,
            ),
          ],
        ),
      ],
    );
  }
}
