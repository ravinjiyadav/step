import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:step_app/routes/app_routes.dart';
import 'package:step_app/utilities/app_strings.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/utilities/text_size_utility.dart';
import 'package:step_app/widgets/buttons/custom_button.dart';

class CreditBalanceView extends StatelessWidget {
  final String amount = "2000";
  const CreditBalanceView({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16.w),
      padding: EdgeInsets.symmetric(vertical: 10.w, horizontal: 16.w),

      decoration: BoxDecoration(
        color: ColorUtility.color0D0D0E,
        borderRadius: BorderRadius.circular(8.0),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Credit Balance",
            style: StyleUtility.soraBoldFBF8FFTextStyle.copyWith(
              fontSize: 14.sp,
              color: ColorUtility.colorFBF8FF,
              fontWeight: FontWeight.w700,
            ),
          ),
          SizedBox(height: 10.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "$amount ${AppStrings.coinName}",
                style: StyleUtility.soraBoldFBF8FFTextStyle.copyWith(
                  fontSize: 16.sp,
                  color: ColorUtility.colorFBF8FF,
                  fontWeight: FontWeight.w700,
                ),
              ),
              SizedBox(width: 5.w),
              CustomButton(
                height: 35.h,
                width: 100.w,
                fontsize: 12.sp,
                buttonText: "View History",
                onTap: () {
                  Routes.creditHistoryScreen();
                },
              ),
            ],
          ),
        ],
      ),
    );
  }
}
