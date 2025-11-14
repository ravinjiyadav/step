import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:step_app/routes/app_routes.dart';
import 'package:step_app/utilities/app_strings.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/utilities/text_size_utility.dart';
import 'package:step_app/widgets/buttons/custom_button.dart';

class CreditBalanceView extends StatelessWidget {
  final String creditBalance;
  final String noteText;

  const CreditBalanceView({
    super.key,
    required this.creditBalance,
    required this.noteText,
  });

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
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                "$creditBalance ${AppStrings.coinName}",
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

          SizedBox(height: 20.h),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 12.h),
            decoration: BoxDecoration(
              border: Border.all(
                color: ColorUtility.colorEFC901.withAlpha(50),
                width: 2.0,
              ),
              borderRadius: BorderRadius.circular(4.0),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.star, color: ColorUtility.colorEFC901, size: 22.sp),
                SizedBox(width: 5.w),
                Expanded(
                  child: Text(
                    noteText,
                    style: StyleUtility.soraRegular999999TextStyle.copyWith(
                      fontSize: 12.sp,
                      color: ColorUtility.colorEFC901,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
