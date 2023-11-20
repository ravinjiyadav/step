// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/image_utility.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/utilities/text_size_utility.dart';

Widget leaderBoardList() {
  return Expanded(
      child: ListView.builder(
          itemCount: 20,
          shrinkWrap: true,
          itemBuilder: (context, i) {
            return Container(
              width: getWidth(),
              margin: EdgeInsets.only(bottom: 12.h),
              padding: EdgeInsets.all(10),
              decoration: BoxDecoration(
                  color: ColorUtility.bgColor,
                  borderRadius:
                      borderRadiuscircular(TextSizeUtility.itemBorderRadius12)),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    width: getWidth(0.13),
                    padding: EdgeInsets.only(left: 10.w),
                    child: Text(
                      '1',
                      style: StyleUtility.ts16white400SoroFBF8FF
                          .copyWith(height: 2.4),
                    ),
                  ),
                  Expanded(
                    child: Row(
                      children: [
                        Container(
                          width: 50.h,
                          height: 50.h,
                          decoration: BoxDecoration(
                              color: Colors.yellow,
                              borderRadius: borderRadiuscircular(10),
                              image: DecorationImage(
                                  image: AssetImage(ImageUtility.logo))),
                        ),
                        sizedboxWidth(16.0),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Smith Xavier",
                              style: StyleUtility.headerTextStyle,
                            ),
                            Text(
                              "3050",
                              style: StyleUtility.headerTextStyle,
                            ),
                          ],
                        )
                      ],
                    ),
                  ),
                  Container(
                    width: 50.h,
                    height: 50.h,
                    decoration: BoxDecoration(
                        // color: Colors.yellow,
                        borderRadius: borderRadiuscircular(10),
                        image: DecorationImage(
                            image: AssetImage(ImageUtility.price))),
                  ),
                ],
              ),
            );
          }));
}
