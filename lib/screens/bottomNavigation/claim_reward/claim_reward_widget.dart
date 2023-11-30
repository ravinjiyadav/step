import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/image_utility.dart';
import 'package:step_app/utilities/style_utility.dart';

Widget stepMintClaim() {
  return Container(
    padding: EdgeInsets.all(15.w),
    width: getWidth(),
    decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8.r),
        gradient:
            LinearGradient(colors: ColorUtility.borderButtonColor20opacity)),
    child: Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          sizedboxheight(10),
          Text(
            "6,251 Steps counted",
            style: StyleUtility.ts14white400Soro
                .copyWith(color: ColorUtility.colorE8E8E8),
          ),
          sizedboxheight(10),
          Row(
            children: [
              SizedBox(
                width: getWidth(0.07),
                child: Image.asset(ImageUtility.coinIcon),
              ),
              sizedboxWidth(5),
              Text(
                "1,150 MNT",
                style: StyleUtility.ts18white600SoroFBFBFF
                    .copyWith(color: ColorUtility.colorFFFFF),
              )
            ],
          ),
          sizedboxheight(15),
        ],
      ),
    ),
  );
}
