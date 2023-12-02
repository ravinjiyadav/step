// ignore_for_file: prefer_const_constructors, prefer_interpolation_to_compose_strings
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/networking/connectivity_plus/connectivity_plus_controller.dart';
import 'package:step_app/screens/bottomNavigation/activities/activities_controller.dart';
import 'package:step_app/screens/bottomNavigation/activities/fl_bar_column_chart_widget.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/enum.dart';
import 'package:step_app/utilities/style_utility.dart';

Widget dailyStepsDetails(ActivitiesController controller) {
  return Obx(() => InkWell(
        onTap: () async {},
        child: Column(
          children: [
            Align(
              alignment: Alignment.center,
              child: Text(
                "${controller.activityWeekMonthModel.value.totalSteps} Steps",
                style: StyleUtility.ts24white400SoroFBF8FF.copyWith(
                  color: ColorUtility.colorE8E8E8,
                ),
              ),
            ),
            Text(
              "Burned ~${controller.activityWeekMonthModel.value.calloryBurn} Cal",
              style: StyleUtility.ts14white400Soro.copyWith(
                color: ColorUtility.color999999,
              ),
            ),
            Text(
              "Goal: ${controller.activityWeekMonthModel.value.totalGoal} Steps/day",
              style: StyleUtility.ts14white400Soro.copyWith(
                color: ColorUtility.color999999,
              ),
            ),
          ],
        ),
      ));
}

Widget tabRowactivity(ActivitiesController controller) {
  return Row(
    children: [
      // Expanded(
      //   child: GestureDetector(
      //     onTap: () async {
      //       await controller.onClickTab(ActivityTab.everyday);
      //     },
      //     child: Container(
      //       padding: EdgeInsets.all(8.0),
      //       alignment: Alignment.center,
      //       decoration: BoxDecoration(
      //         borderRadius: BorderRadius.circular(4.0),
      //         color: controller.tabSelected.value == ActivityTab.everyday
      //             ? ColorUtility.colorFBF8FF // Selected color
      //             : ColorUtility.color999999
      //                 .withOpacity(0.10), // Non-selected color
      //       ),
      //       child: Text(
      //         "Every day",
      //         style: controller.tabSelected.value == ActivityTab.everyday
      //             ? StyleUtility.soraRegularWhiteTextStyle.copyWith(
      //                 color: ColorUtility.color0D0D0E) // Selected text style
      //             : StyleUtility.soraRegularWhiteTextStyle.copyWith(
      //                 color:
      //                     ColorUtility.colorDBDBDB), // Non-selected text style
      //       ),
      //     ),
      //   ),
      // ),
      // SizedBox(
      //   width: 10.w,
      // ),
      Expanded(
        child: GestureDetector(
          onTap: () async {
            await controller.onClickTab(ActivityTab.week);
          },
          child: Container(
            padding: EdgeInsets.all(8.0),
            alignment: Alignment.center,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(4.0),
              color: controller.tabSelected.value == ActivityTab.week
                  ? ColorUtility.colorFBF8FF // Selected color
                  : ColorUtility.color999999
                      .withOpacity(0.10), // Non-selected color
            ),
            child: Text(
              "Week",
              style: controller.tabSelected.value == ActivityTab.week
                  ? StyleUtility.soraRegularWhiteTextStyle.copyWith(
                      color: ColorUtility.color0D0D0E) // Selected text style
                  : StyleUtility.soraRegularWhiteTextStyle.copyWith(
                      color:
                          ColorUtility.colorDBDBDB), // Non-selected text style
            ),
          ),
        ),
      ),
      SizedBox(
        width: 10.w,
      ),
      Expanded(
        child: GestureDetector(
          onTap: () async {
            await controller.onClickTab(ActivityTab.month);
          },
          child: Container(
            // height: 32.h,
            padding: EdgeInsets.all(8.0),
            alignment: Alignment.center,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(4.0),
              color: controller.tabSelected.value == ActivityTab.month
                  ? ColorUtility.colorFBF8FF // Selected color
                  : ColorUtility.color999999
                      .withOpacity(0.10), // Non-selected color
            ),
            child: Text(
              "Month",
              style: controller.tabSelected.value == ActivityTab.month
                  ? StyleUtility.soraRegularWhiteTextStyle.copyWith(
                      color: ColorUtility.color0D0D0E) // Selected text style
                  : StyleUtility.soraRegularWhiteTextStyle.copyWith(
                      color:
                          ColorUtility.colorDBDBDB), // Non-selected text style
            ),
          ),
        ),
      ),
    ],
  );
}

// Widget flchartBar() {
//   return Container(
//     width: getWidth(),
//     height: getHeight(0.5),
//     padding: EdgeInsets.all(8.w),
//     decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(16.0),
//         gradient: LinearGradient(colors: ColorUtility.borderButtonColor)),
//     child: Column(children: [
//       sizedboxheight(10),
//       BarChart(BarChartData(
//           borderData: FlBorderData(
//               border: const Border(
//             top: BorderSide.none,
//             right: BorderSide.none,
//             left: BorderSide(width: 1),
//             bottom: BorderSide(width: 1),
//           )),
//           groupsSpace: 10,
//           barGroups: [
//             BarChartGroupData(x: 1, barRods: [
//               BarChartRodData(
//                   fromY: 0, toY: 10, width: 15, color: Colors.amber),
//             ]),
//             BarChartGroupData(x: 2, barRods: [
//               BarChartRodData(
//                   fromY: 0, toY: 10, width: 15, color: Colors.amber),
//             ]),
//             BarChartGroupData(x: 3, barRods: [
//               BarChartRodData(
//                   fromY: 0, toY: 15, width: 15, color: Colors.amber),
//             ]),
//             BarChartGroupData(x: 4, barRods: [
//               BarChartRodData(
//                   fromY: 0, toY: 10, width: 15, color: Colors.amber),
//             ]),
//             BarChartGroupData(x: 5, barRods: [
//               BarChartRodData(
//                   fromY: 0, toY: 11, width: 15, color: Colors.amber),
//             ]),
//             BarChartGroupData(x: 6, barRods: [
//               BarChartRodData(
//                   fromY: 0, toY: 10, width: 15, color: Colors.amber),
//             ]),
//             BarChartGroupData(x: 7, barRods: [
//               BarChartRodData(
//                   fromY: 0, toY: 10, width: 15, color: Colors.amber),
//             ]),
//             BarChartGroupData(x: 8, barRods: [
//               BarChartRodData(
//                   fromY: 0, toY: 10, width: 15, color: Colors.amber),
//             ]),
//           ])),
//     ]),
//   );
// }

Widget barChart(ActivitiesController controller) {
  return Container(
      width: getWidth(),
      // height: getHeight(0.5),
      padding: EdgeInsets.all(16.h),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16.0),
          gradient: LinearGradient(colors: ColorUtility.borderButtonColor)),
      child: Column(
        children: [
          flBarColumnChartWidget(controller),
          sizedboxheight(10),
          Divider(
            color: ColorUtility.color999999.withOpacity(0.20),
          ),
          sizedboxheight(10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              dailyStepsChartDetails("Avg Daily Steps",
                  controller.activityWeekMonthModel.value.stepsAvrage, "Steps"),
              dailyStepsChartDetails(
                  "Avg Daily Distance",
                  "~${controller.activityWeekMonthModel.value.distanceAvrage}",
                  "KM"),
              dailyStepsChartDetails(
                  "Distance",
                  "~${controller.activityWeekMonthModel.value.distanceTotal}",
                  "KM")
            ],
          )
        ],
      ));
}

Widget dailyStepsChartDetails(String titile, String value, String subText) {
  return Column(
    children: [
      Text(
        titile,
        style: StyleUtility.ts12white400Soro
            .copyWith(color: ColorUtility.color999999, fontSize: 10.sp),
      ),
      Align(
        alignment: Alignment.center,
        child: Text(
          value,
          style: StyleUtility.ts14white400Soro.copyWith(
            color: ColorUtility.colorE8E8E8,
          ),
        ),
      ),
      Text(
        subText,
        style: StyleUtility.ts14white400Soro.copyWith(
          color: ColorUtility.colorE8E8E8,
          fontSize: 10.sp,
        ),
      ),
    ],
  );
}

Widget highestRecordList(ActivitiesController controller) {
  return Obx(() => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Highest Single-Week record",
            style: StyleUtility.ts12white400Soro
                .copyWith(color: ColorUtility.color999999),
          ),
          sizedboxheight(15),
          staticsDetailWidget(
              controller.activityWeekMonthModel.value.dayWithMaxSteps),
          sizedboxheight(15),
          staticsDetailWidget(
              "${controller.activityWeekMonthModel.value.hourFromMin} Walk"),
          sizedboxheight(15),
          staticsDetailWidget(
              "${controller.activityWeekMonthModel.value.maxSteps} Steps"),
        ],
      ));
}

Widget staticsDetailWidget(String text) {
  return Container(
    width: getWidth(),
    padding: EdgeInsets.all(16.h),
    margin: EdgeInsets.only(bottom: 10.h),
    decoration: BoxDecoration(
        gradient: LinearGradient(colors: ColorUtility.borderButtonColor),
        borderRadius: borderRadiuscircular(10.r)),
    child: Text(
      text,
      style: StyleUtility.ts14white400Soro
          .copyWith(color: ColorUtility.colorFBF8FF),
    ),
  );
}
