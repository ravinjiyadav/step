
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:step_app/screens/bottomNavigation/dashboard/dashboard_screen_provider.dart';
import 'package:step_app/utilities/circular_progress_bar.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/const_funtions.dart';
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

        Container(
          alignment: Alignment.bottomCenter,
          child: Image.asset(
            ImageUtility.dashboardBgGif,
            height: 351.h,

            fit: BoxFit.fill,
          ),
        ),
        Container(
          // height: 227.sp,
          // width: 227.sp,
          // alignment: Alignment.center,
          // decoration: BoxDecoration(
          //   shape: BoxShape.circle,
          //   gradient:
          //   LinearGradient(colors: ColorUtility.borderButtonColor20opacity),
          // ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // testWidget(20),
              CustomPaint(
                foregroundPainter: MyPainter(
                    lineColor: Colors.transparent,
                    completeColor: ColorUtility.circleGradientColor,
                      completePercent: 50,
                  //  completePercent: provider.valueForCircularProgress,
                    //  completePercent: 100,
                    width: 12.0.sp),
                child: Container(
                  margin: EdgeInsets.all(3.sp),
                  // width: 176.sp,
                  // height: 176.sp,
                  width: 201.sp,
                  height: 201.sp,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                      color: Colors.black,),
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
                                .copyWith(
                              fontSize: TextSizeUtility.textSize32.sp
                            ),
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
                         SizedBox(height: 13.h,),
                          Text(
                            (10000 - provider.totalSteps) >= 0
                                ? "${10000 - provider.totalSteps} Steps Left"
                                : "0 Steps Left",
                            style: StyleUtility.ts12white400Soro
                                .copyWith(
                              fontSize: TextSizeUtility.textSize16.sp,
                                color: Colors.white.withValues(alpha: 0.5)),
                          )
                        ],
                      )),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}