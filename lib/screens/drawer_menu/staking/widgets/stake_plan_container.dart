import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/image_utility.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/utilities/text_size_utility.dart';

class StakePlanContainer extends StatelessWidget {
  final String monthText, percentText;
  final LinearGradient gradient;
  const StakePlanContainer(
      {super.key,
      required this.monthText,
      required this.percentText,
      required this.gradient});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 80.h,
      width: 90.w,
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        gradient: gradient,
        image: DecorationImage(
            image: ExactAssetImage(ImageUtility.staticsBgImg),
            fit: BoxFit.cover),
        borderRadius: BorderRadius.circular(8.0),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(monthText,
              style: StyleUtility.soraBoldFBF8FFTextStyle.copyWith(
                  fontSize: 12.sp,
                  color: ColorUtility.colorFBF8FF,
                  fontWeight: FontWeight.w700)),
          Text(
            percentText,
            textAlign: TextAlign.center,
            style: StyleUtility.soraRegularWhiteTextStyle.copyWith(
                fontSize: TextSizeUtility.textSize14.sp,
                color: ColorUtility.color999999),
          ),
        ],
      ),
    );
  }
}
