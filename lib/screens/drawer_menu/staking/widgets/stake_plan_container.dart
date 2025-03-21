import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/utilities/text_size_utility.dart';

class StakePlanContainer extends StatelessWidget {
  final String monthText, percentText;
  final String selectImg;
  const StakePlanContainer(
      {super.key,
      required this.monthText,
      required this.percentText,
      required this.selectImg});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 100.h,
      width: 100.w,
      padding: EdgeInsets.all(10.w),
      decoration: BoxDecoration(
        image: DecorationImage(
          image: ExactAssetImage(
            selectImg,
          ),
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(monthText,
              style: StyleUtility.soraBoldFBF8FFTextStyle.copyWith(
                  fontSize: 12.sp,
                  color: ColorUtility.colorFBF8FF,
                  fontWeight: FontWeight.w700)),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                percentText,
                textAlign: TextAlign.center,
                style: StyleUtility.soraRegularWhiteTextStyle.copyWith(
                    fontSize: TextSizeUtility.textSize14.sp,
                    color: ColorUtility.color999999),
              ),
              Text(
                "APR",
                textAlign: TextAlign.center,
                style: StyleUtility.soraRegularWhiteTextStyle.copyWith(
                    fontSize: TextSizeUtility.textSize14.sp,
                    color: ColorUtility.color999999),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
