//********************************************************   Modification Phase 3 In Activity Screen *********************************************************************/

// ignore_for_file: prefer_const_constructors, prefer_interpolation_to_compose_strings
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/screens/bottomNavigation/activities/activities_controller.dart';
import 'package:step_app/screens/bottomNavigation/activities/fl_bar_column_chart_widget.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/enum.dart';
import 'package:step_app/utilities/image_utility.dart';
import 'package:step_app/utilities/style_utility.dart';

Widget barChart(ActivitiesController controller) {
  String dailyMonthly =
      controller.tabSelected.value == ActivityTab.month ? "Monthly" : "Daily";

  return Obx(() {
    return Column(
      children: [
        Padding(
          padding:
              EdgeInsets.only(top: 10.h, bottom: 15.h, right: 8.0, left: 8.0),
          child: Divider(
            color: ColorUtility.color2E2E2E,
          ),
        ),
        flBarColumnChartWidget(controller),
        SizedBox(
          height: 20.h,
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            dailyStepsChartDetails(
              ImageUtility.circleStepIcon,
              "Avg $dailyMonthly Steps",
              "${controller.activityWeekMonthModel.value.stepsAvrage} Steps",
            ),
            dailyStepsChartDetails(
              ImageUtility.distanceIcon,
              "Distance",
              "${controller.activityWeekMonthModel.value.distanceTotal} KM",
            ),
            // dailyStepsChartDetails(
            //   ImageUtility.caloriIcon,
            //   "Distance",
            //   "${controller.activityWeekMonthModel.value.distanceTotal}KM",
            // )
            dailyStepsChartDetails(
              ImageUtility.caloriIcon,
              "Calories",
              controller.activityWeekMonthModel.value.calloryBurn,
            )
          ],
        )
      ],
    );
  });
}

Widget dailyStepsChartDetails(String image, String titile, String value) {
  return Container(
    height: 135.h,
    width: 105.w,
    margin: EdgeInsets.all(3.w),
    padding: EdgeInsets.all(10.0),
    decoration: BoxDecoration(
        color: ColorUtility.color0D0D0E,
        borderRadius: BorderRadius.circular(5.0),
        image: DecorationImage(
            image: ExactAssetImage(ImageUtility.stakingImg), fit: BoxFit.fill)),
    child: Column(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        SizedBox(
          height: 1.0,
        ),
        SizedBox(
          height: 34.h,
          width: 32.w,
          child: Image.asset(image),
        ),
        Text(
          titile,
          textAlign: TextAlign.center,
          style: StyleUtility.ts12white400Soro
              .copyWith(color: ColorUtility.color999999, fontSize: 10.sp),
        ),
        Text(
          value,
          textAlign: TextAlign.center,
          style: StyleUtility.ts14white400Soro.copyWith(
            color: ColorUtility.colorE8E8E8,
          ),
        ),
      ],
    ),
  );
}

Widget highestRecordList(ActivitiesController controller) {
  return Obx(() => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            controller.tabSelected.value == ActivityTab.week
                ? "Highest single week record"
                : "Highest single month record",
            style: StyleUtility.soraSemiBoldFFFFFTextStyle
                .copyWith(color: ColorUtility.colorE8E8E8, fontSize: 14.sp),
          ),
          sizedboxheight(15),
          staticsDetailWidget(
              controller.activityWeekMonthModel.value.dayWithMaxSteps),
          sizedboxheight(15),
          staticsDetailWidget(
              controller.activityWeekMonthModel.value.hourFromMin),
          sizedboxheight(15),
          staticsDetailWidget(
              "${controller.activityWeekMonthModel.value.maxSteps} Steps"),
        ],
      ));
}

Widget staticsDetailWidget(String text) {
  return Container(
    width: getWidth(),
    padding: EdgeInsets.all(13.h),
    decoration: BoxDecoration(
        color: ColorUtility.color181818,
        borderRadius: borderRadiuscircular(10.r)),
    child: Text(
      text,
      style: StyleUtility.ts14white400Soro
          .copyWith(color: ColorUtility.colorFBF8FF),
    ),
  );
}
