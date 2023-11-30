// ignore_for_file: prefer_const_constructors, prefer_interpolation_to_compose_strings

import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:step_app/screens/bottomNavigation/activities/activities_controller.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/enum.dart';
import 'package:step_app/utilities/style_utility.dart';

Widget dailyStepsDetails() {
  return Column(
    children: [
      Align(
        alignment: Alignment.center,
        child: Text(
          "6,050 Steps",
          style: StyleUtility.ts24white400SoroFBF8FF.copyWith(
            color: ColorUtility.colorE8E8E8,
          ),
        ),
      ),
      Text(
        "Goal: 10,000 Steps",
        style: StyleUtility.ts14white400Soro.copyWith(
          color: ColorUtility.color999999,
        ),
      ),
    ],
  );
}

Widget tabRowactivity(ActivitiesController controller) {
  return Row(
    children: [
      Expanded(
        child: GestureDetector(
          onTap: () {
            controller.tabSelected.value = ActivityTab.everyday;
          },
          child: Container(
            padding: EdgeInsets.all(8.0),
            alignment: Alignment.center,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(4.0),
              color: controller.tabSelected.value == ActivityTab.everyday
                  ? ColorUtility.colorFBF8FF // Selected color
                  : ColorUtility.color999999
                      .withOpacity(0.10), // Non-selected color
            ),
            child: Text(
              "Every day",
              style: controller.tabSelected.value == ActivityTab.everyday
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
          onTap: () {
            controller.tabSelected.value = ActivityTab.week;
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
          onTap: () {
            controller.tabSelected.value = ActivityTab.month;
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

Widget barChart() {
  return Container(
      width: getWidth(),
      // height: getHeight(0.5),
      padding: EdgeInsets.all(8.w),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16.0),
          gradient: LinearGradient(colors: ColorUtility.borderButtonColor)),
      child: Column(
        children: [
          AspectRatio(
            aspectRatio: 1.3,
            child: BarChart(
              BarChartData(
                backgroundColor: Colors.transparent,
                alignment: BarChartAlignment.spaceAround,
                maxY: 100,

                titlesData: FlTitlesData(
                  rightTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      getTitlesWidget: (value, meta) {
                        return Text(
                          "Data",
                          style: TextStyle(color: Colors.white),
                        );
                      },
                    ),
                  ),
                  // leftTitles: Null,
                  // Update here
                  bottomTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      getTitlesWidget: (value, meta) {
                        return Text(
                          "Data",
                          style: TextStyle(color: Colors.white),
                        );
                      },
                    ),
                  ), // Update here
                ),
                // titlesData: FlTitlesData(
                //   leftTitles: SideTitles(showTitles: true),
                //   bottomTitles: SideTitles(showTitles: true),
                // ),
                borderData: FlBorderData(
                  show: true,
                  border: Border.all(color: const Color(0xff37434d), width: 1),
                ),
                barGroups: getBarGroups(),
              ),
            ),
          ),
          sizedboxheight(10),
          Divider(
            color: ColorUtility.color999999.withOpacity(0.20),
          ),
          sizedboxheight(10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              dailyStepsChartDetails("Avg Daily Steps", "6,050", "Steps"),
              dailyStepsChartDetails("Avg Daily Distance", "1.34", "KM"),
              dailyStepsChartDetails("Steps", "25,015", "KM")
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

List<BarChartGroupData> getBarGroups() {
  List<BarChartGroupData> barGroups = [];

  // Sample data, you can replace it with your own data
  List<double> barChart1 = [
    20,
    45,
    78,
    32,
    56,
    44,
    45,
  ];
  // List<double> barChart2 = [30, 15, 45, 80];

  for (var i = 0; i < barChart1.length; i++) {
    barGroups.add(BarChartGroupData(
      x: i,
      barsSpace: 4,
      barRods: [
        BarChartRodData(
          color: Colors.blue,
          width: 16.0,
          toY: barChart1[i],
        ),
        // BarChartRodData(
        //   toY: barChart2[i],
        //   color: Colors.red,
        //   width: 16,
        // ),
      ],
    ));
  }
  return barGroups.isNotEmpty ? barGroups : List<BarChartGroupData>.empty();
}

Widget highestRecordList() {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        "Highest Single-Week record",
        style: StyleUtility.ts12white400Soro
            .copyWith(color: ColorUtility.color999999),
      ),
      sizedboxheight(15),
      ListView.builder(
          itemCount: 10,
          shrinkWrap: true,
          physics: NeverScrollableScrollPhysics(),
          itemBuilder: (context, i) {
            return Container(
              padding: EdgeInsets.all(16.h),
              margin: EdgeInsets.only(bottom: 10.h),
              decoration: BoxDecoration(
                  gradient:
                      LinearGradient(colors: ColorUtility.borderButtonColor),
                  borderRadius: borderRadiuscircular(10.r)),
              child: Text(
                "10/10/23 / 17/10/23",
                style: StyleUtility.ts14white400Soro
                    .copyWith(color: ColorUtility.colorFBF8FF),
              ),
            );
          })
    ],
  );
}
