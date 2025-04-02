import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:step_app/routes/app_routes.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/style_utility.dart';

class SelectPurchaseNft extends StatelessWidget {
  final String text;
  SelectPurchaseNft({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Routes.nftboxDetailScreen();
      },
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 14.w,vertical: 8.h),
        decoration: BoxDecoration(
            color: ColorUtility.color0E0E0F,
            borderRadius: BorderRadius.circular(8.0),
            border: Border.all(
                width: 1.w,
                color: ColorUtility.colorFBF8FF.withValues(alpha: 0.30))),
        child: Text(
          text,
          style: StyleUtility.soraSemiBoldFBF8FFTextStyle
              .copyWith(fontSize: 10.sp),
        ),
      ),
    );
  }
}
