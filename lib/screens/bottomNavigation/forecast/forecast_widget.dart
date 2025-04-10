import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/style_utility.dart';

Widget forecastContainercomman(image, text, termsText, {bool? divider}) {
  return Padding(
    padding: EdgeInsets.all(8.w),
    child: Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                SizedBox(
                  width: 20.w,
                  height: 20.h,
                  child: Image.asset(
                    image,
                    color: ColorUtility.color56E3FF,
                  ),
                ),
                SizedBox(
                  width: 10.w,
                ),
                Text(
                  text,
                  style: StyleUtility.ts14white400Soro
                      .copyWith(fontWeight: FontWeight.w600),
                ),
              ],
            ),
            Text(
              termsText,
              style: StyleUtility.ts14white400Soro,
            )
          ],
        ),
        sizedboxheight(10.h),
        divider == false
            ? Container()
            : Divider(
                color: ColorUtility.color999999.withValues(alpha: 0.50),
                thickness: 1.0,
              )
      ],
    ),
  );
}
