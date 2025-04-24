//********************************************************   Modification Phase 3 In Activity Screen *********************************************************************/

// ignore_for_file: prefer_const_constructors, avoid_unnecessary_containers, avoid_print

import 'dart:math';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:step_app/screens/bottomNavigation/activities/activities_controller.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/enum.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/widgets/no_data_found.dart';

Widget flBarColumnChartWidget(ActivitiesController controller) {
  return Obx(() => SizedBox(
        height: 160.h,
        child: AspectRatio(
          aspectRatio: 2.0,
          child: controller.isLoading.value
              ? circleProgressIndCustom()
              : BarChart(
                  BarChartData(
                      barTouchData: BarTouchData(
                        touchTooltipData: BarTouchTooltipData(
                          getTooltipColor: (group) {
                            return Colors.white;
                          },
                        ),
                      ),
                      backgroundColor: Colors.transparent,
                      alignment: BarChartAlignment.spaceAround,
                      gridData: FlGridData(
                          show: false,
                          drawHorizontalLine: false,
                          drawVerticalLine: false,
                          getDrawingHorizontalLine: (v) {
                            return FlLine(
                                color: Colors.grey.withValues(alpha: 0.2),
                                strokeWidth: 1.0);
                          }),
                      titlesData: FlTitlesData(
                          topTitles: AxisTitles(
                              sideTitles: SideTitles(showTitles: false)),
                          leftTitles: AxisTitles(
                              sideTitles: SideTitles(showTitles: false)),
                          bottomTitles:
                              AxisTitles(sideTitles: bottomTitles(controller)),
                          rightTitles: AxisTitles(
                              sideTitles:

                                  //  rightTitles(2000)
                                  rightTitles(controller.tabSelected.value ==
                                          ActivityTab.week
                                      ? 2000
                                      : 62000))),
                      borderData: FlBorderData(border: const Border()),
                      barGroups: getBarGroups2(
                          controller.activityWeekMonthModel.value
                              .flColumnChartValueList,
                          controller.tabSelected.value == ActivityTab.week
                              ? 10000.0
                              : 310000.0)),
                ),
        ),
      ));
}

List<BarChartGroupData> getBarGroups2(
    List<double> barChartValue, double maxStep) {
  List<BarChartGroupData> barGroups = [];

  // Always show 7 bars (you can adjust the number as needed)
  int totalBars = barChartValue.isNotEmpty ? barChartValue.length : 7;

  // Fallback values if list is empty
  if (barChartValue.isEmpty) {
    barChartValue = List.filled(totalBars, 0.0);
  }

  double maxY = barChartValue.reduce((a, b) => a > b ? a : b);
  // maxY = maxY > 0 ? maxY : 10000; // Ensure background bar has height
  maxY = maxY > 0 ? maxY : 10000; // Ensure background bar has height

  for (var i = 0; i < totalBars; i++) {
    double value = i < barChartValue.length ? barChartValue[i] : 0;

    barGroups.add(
      BarChartGroupData(
        x: i + 1,
        barsSpace: 3,
        barRods: [
          BarChartRodData(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: ColorUtility.flChartGradientColor,
            ),
            width: totalBars < 8 ? 16.0.w : 10.0.w,
            toY: value,
            borderRadius: BorderRadius.circular(12.sp),
            backDrawRodData: BackgroundBarChartRodData(
              show: true,
              //  toY: 10000, // Always keep background pillar max
              toY: maxStep, // Always keep background pillar max
              color: ColorUtility.color28303f,
            ),
          ),
        ],
      ),
    );
  }

  return barGroups;
}

List<BarChartGroupData> getBarGroups(List<double> barChartValue) {
  List<BarChartGroupData> barGroups = [];
  for (var i = 0; i < barChartValue.length; i++) {
    barGroups.add(BarChartGroupData(
      x: i + 1,
      barsSpace: 3,
      barRods: [
        BarChartRodData(
            gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: ColorUtility.flChartGradientColor),
            width: barChartValue.length < 8 ? 16.0.w : 10.w,
            toY: barChartValue[i],
            borderRadius: BorderRadius.circular(12.sp),
            backDrawRodData: BackgroundBarChartRodData(
                show: true,
                toY: barChartValue.reduce(max),
                color: ColorUtility.color28303f)),
      ],
    ));
  }
  return barGroups.isNotEmpty ? barGroups : List<BarChartGroupData>.empty();
}

// bottom tile

bottomTitles(ActivitiesController controller) {
  return SideTitles(
    reservedSize: getHeight(0.0222) + 9,
    interval: 1,
    showTitles: true,
    getTitlesWidget: (value, meta) {
      return Center(
          child: Obx(
        () => Text(
            controller.tabSelected.value == ActivityTab.week
                ? weekLetterList[value.toInt() - 1]
                : monthLetterList[value.toInt() - 1],
            style: StyleUtility.ts12white300Soro),
      ));
    },
  );
}

rightTitles(double interval1) {
  int textLength = 3;
  return SideTitles(
    showTitles: true,
    interval: interval1,
    reservedSize: textLength < 5 ? getWidth(0.077) + 15 : getWidth(0.085) + 15,
    getTitlesWidget: (value, meta) {
      var formattedNumber = NumberFormat.compact().format(value.toInt());
      return Text(formattedNumber,
          textAlign: TextAlign.center, style: StyleUtility.ts12white300Soro);
    },
  );
}

List<int> rightTileValueList = <int>[];

ganaretRightValueaList(int value) {
  if (!rightTileValueList.contains(value)) {
    rightTileValueList.add(value);
  }
}

List weekLetterList = ['S', 'M', 'T', 'W', 'T', 'F', 'S'];
List monthLetterList = [
  'J',
  'F',
  'M',
  'A',
  'M',
  'J',
  'J',
  'A',
  'S',
  'O',
  'N',
  'D'
];
