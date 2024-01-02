// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/image_utility.dart';
import 'package:step_app/utilities/style_utility.dart';

Widget circleProgressIndCustom(
    {bool isTopPadding = false,
    double? topPadding,
    Color color = Colors.purpleAccent}) {
  return Center(
    child: Padding(
      padding: EdgeInsets.only(
          top: topPadding ?? (isTopPadding ? getHeight(0.2) : 0)),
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

Widget circleProgressIndCustomDialogBehv(
    {bool isTopPadding = false,
    double? topPadding,
    Color color = Colors.purpleAccent}) {
  return Container(
    width: getWidth(),
    height: getHeight(),
    color: Colors.black38,
    child: Center(
      child: Padding(
        padding: EdgeInsets.only(
            top: topPadding ?? (isTopPadding ? getHeight(0.2) : 0)),
        child: SizedBox(
          width: getHeight(0.038),
          height: getHeight(0.038),
          child: CircularProgressIndicator(
            color: color,
            strokeWidth: 3.r,
          ),
        ),
      ),
    ),
  );
}

Widget circleProgressIndCustomDialogBehv1(
    {bool isTopPadding = false,
    double? topPadding,
    Color color = Colors.purpleAccent}) {
  return Container(
    width: getWidth(),
    height: getHeight(),
    color: Colors.black38,
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Container(
          width: 300.w,
          padding: EdgeInsets.symmetric(horizontal: 20.h, vertical: 25.h),
          decoration: BoxDecoration(
              color: ColorUtility.bgColor,
              borderRadius: borderRadiuscircular(10.r)),
          child: Column(
            children: [
              Center(
                child: Padding(
                  padding: EdgeInsets.only(
                      top: topPadding ?? (isTopPadding ? getHeight(0.2) : 0)),
                  child: SizedBox(
                    width: getHeight(0.038),
                    height: getHeight(0.038),
                    child: CircularProgressIndicator(
                      color: color,
                      strokeWidth: 3.r,
                    ),
                  ),
                ),
              ),
              sizedboxheight(20),
              Text(
                "Your Request is Processing..",
                style: StyleUtility.ts14white400Soro,
              )
            ],
          ),
        )
      ],
    ),
  );
}

Widget noDataFound(
    {String text = 'No Record found',
    double? topPadding,
    bool isTopPadding = false}) {
  return Center(
    child: Padding(
      padding: EdgeInsets.only(
          top: topPadding ?? (isTopPadding ? getHeight(0.2) : 0)),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(
            width: 100.h,
            height: 100.h,
            child: Image.asset(ImageUtility.noDataImage),
          ),
          sizedboxGetheight(0.01),
          Text(
            text,
            style: StyleUtility.ts16white400SoroFBF8FF,
          ),
        ],
      ),
    ),
  );
}

//  controller.isLoading.value ? circleProgressIndCustom(): controller.leaderboardList.isEmpty ? noDataFound(text: 'No Data')              :




