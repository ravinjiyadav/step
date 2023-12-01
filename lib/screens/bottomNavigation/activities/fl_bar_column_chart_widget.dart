import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:step_app/screens/bottomNavigation/activities/activities_controller.dart';

Widget flBarColumnChartWidget(ActivitiesController controller) {
  return AspectRatio(
    aspectRatio: 1.3,
    child: BarChart(
      BarChartData(
        backgroundColor: Colors.transparent,
        alignment: BarChartAlignment.spaceAround,
        // maxY: 100,

        titlesData: FlTitlesData(
          rightTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              getTitlesWidget: (value, meta) {
                return const Text(
                  "D_x",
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
                return const Text(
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
        barGroups: getBarGroups(
            controller.activityWeekMonthModel.value.flColumnChartValueList),
      ),
    ),
  );
}

List<BarChartGroupData> getBarGroups(List<double> barChartValue) {
  List<BarChartGroupData> barGroups = [];
  for (var i = 0; i < barChartValue.length; i++) {
    barGroups.add(BarChartGroupData(
      x: i,
      barsSpace: 4,
      barRods: [
        BarChartRodData(
          color: Colors.blue,
          width: 16.0,
          toY: barChartValue[i],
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
