// ignore_for_file: prefer_const_constructors, avoid_unnecessary_containers

import 'dart:math';

import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:step_app/screens/bottomNavigation/activities/activities_controller.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/widgets/no_data_found.dart';

Widget flBarColumnChartWidget(ActivitiesController controller) {
  return Obx(() => SizedBox(
        height: getHeight(0.3),
        child: AspectRatio(
          aspectRatio: 1.3,
          child: controller.isLoading.value
              ? circleProgressIndCustom()
              : BarChart(
                  BarChartData(
                    backgroundColor: Colors.transparent,
                    alignment: BarChartAlignment.spaceAround,
                    // maxY: 100,
                    gridData: FlGridData(
                        show: false,
                        drawHorizontalLine: true,
                        drawVerticalLine: false,
                        getDrawingHorizontalLine: (v) {
                          return FlLine(
                              color: Colors.grey.withOpacity(0.2),
                              strokeWidth: 1.0);
                        }),
                    titlesData: FlTitlesData(
                        topTitles: AxisTitles(
                            sideTitles: SideTitles(showTitles: false)),
                        leftTitles: AxisTitles(
                            sideTitles: SideTitles(showTitles: false)),
                        bottomTitles: AxisTitles(sideTitles: bottomTitles()),
                        rightTitles: AxisTitles(sideTitles: rightTitles())),
                    borderData: FlBorderData(
                        border: const Border(
                      // top: BorderSide(color: Color(0xff37434d)),
                      bottom: BorderSide(color: Color(0xff37434d)),
                      // left: BorderSide(color: Color(0xff37434d))
                    )),

                    barGroups: getBarGroups(controller
                        .activityWeekMonthModel.value.flColumnChartValueList),
                  ),
                ),
        ),
      ));
}

List<BarChartGroupData> getBarGroups(List<double> barChartValue) {
  List<BarChartGroupData> barGroups = [];

  for (var i = 0; i < barChartValue.length; i++) {
    barGroups.add(BarChartGroupData(
      x: i + 1,
      barsSpace: 3,
      barRods: [
        BarChartRodData(
            color: const Color(0xFF56E3FF),
            width: barChartValue.length < 8 ? 16.0.w : 10.w,
            toY: barChartValue[i],
            borderRadius: BorderRadius.only(
                topLeft: Radius.circular(2.sp),
                topRight: Radius.circular(2.sp)),
            backDrawRodData: BackgroundBarChartRodData(
                show: true,
                toY: barChartValue.reduce(max),
                color: ColorUtility.colorE8E8E8.withOpacity(0.2))),
      ],
    ));
  }
  return barGroups.isNotEmpty ? barGroups : List<BarChartGroupData>.empty();
}

// bottom tile

bottomTitles() {
  return SideTitles(
    // reservedSize: 30,
    reservedSize: getHeight(0.0222) + 9,
    interval: 1,
    showTitles: true,
    getTitlesWidget: (value, meta) {
      return Center(
        child: Text(value.toInt().toString(),
            style: StyleUtility.ts12white300Soro),
      );
    },
  );
}

// leftTitles() {
//   return SideTitles(
//     // reservedSize: 30,
//     reservedSize: getHeight(0.0222) + 9,
//     interval: 1,
//     showTitles: true,
//     getTitlesWidget: (value, meta) {
//       return Center(
//         child: Text(value.toInt().toString(),
//             style: StyleUtility.ts12white300Soro),
//       );
//     },
//   );
// }
rightTitles() {
  bool metaGreter = false;

  getMetaGreter(max) {
    metaGreter = max > 9999;
  }

  return SideTitles(
    showTitles: true,
    // interval: 100,
    reservedSize: metaGreter ? getWidth(0.076) + 15 : getWidth(0.071) + 15,
    getTitlesWidget: (value, meta) {
      getMetaGreter(meta.max);
      var formattedNumber = NumberFormat.compact().format(value.toInt());
      return Container(
        child: Text(formattedNumber,
            textAlign: TextAlign.center, style: StyleUtility.ts12white300Soro),
      );
    },
  );
}


// bottomTitles(MyPortfolioController _controller) {
//   return SideTitles(
//     // reservedSize: 30,
//     reservedSize: getHeight(0.0222) + 9,
//     interval: 1,
//     showTitles: true,
//     getTitlesWidget: (value, meta) {
//       String text = '';
//       text = _controller.bottomTileList[value.toInt() - 1];

//       return Center(
//         child: Text(text,
//             style: textStyleSubTitle2()!.copyWith(
//               color: colorWhite,
//               fontSize: fontsizeTextStyleSubTitle2,
//             )),
//       );
//     },
//   );
// }

