import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/style_utility.dart';

Widget circleProgressIndCustom(
    {bool isTopPadding = false, Color color = Colors.purpleAccent}) {
  return Center(
    child: Padding(
      padding: EdgeInsets.only(top: isTopPadding ? getHeight(0.2) : 0),
      child: SizedBox(
        width: getHeight(0.038),
        height: getHeight(0.038),
        child: CircularProgressIndicator(
          color: color,
          strokeWidth: 3.r,
        ),
      ),
    ),
  );
}

Widget noDataFound(
    {String text = 'No Data Available', bool isTopPadding = false}) {
  return Center(
    child: Padding(
      padding: EdgeInsets.only(top: isTopPadding ? getHeight(0.2) : 0),
      child: Text(
        text,
        style: StyleUtility.ts16white400SoroFBF8FF,
      ),
    ),
  );
}

//  controller.isLoading.value ? circleProgressIndCustom(): controller.leaderboardList.isEmpty ? noDataFound(text: 'No Data')              :
