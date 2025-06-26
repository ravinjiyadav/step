import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:step_app/screens/bottomNavigation/activities/bmi__bmr_detail/widgets/bmi_info_widget.dart';
import 'package:step_app/screens/bottomNavigation/activities/bmi__bmr_detail/widgets/speedometer_widget.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/image_utility.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/widgets/appbars/common_appbar.dart';

class BMIBMRDetailScreen extends StatelessWidget {
  const BMIBMRDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: appbarOnlyTitleCenter(
        "BMI",
        centerTitle: false,
        isBackBtnShow: true,
      ),
      body: Column(
        children: [
          SpeedometerWidget(),
          Container(
            margin: EdgeInsets.all(16.w),
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8.r),
              border: Border.all(color: ColorUtility.color1A1A1A),
              color: ColorUtility.color090909,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        SizedBox(
                          height: 35.h,
                          child: Image.asset(ImageUtility.bmiIcon),
                        ),
                        SizedBox(width: 10.w),
                        Text(
                          '23.4',
                          style: StyleUtility.soraBoldFFFFFTextStyle.copyWith(
                            fontSize: 22.sp,
                          ),
                        ),
                        SizedBox(width: 10.w),
                        Text(
                          'BMI',
                          style: StyleUtility.soraRegularC3C3C3TextStyle
                              .copyWith(fontSize: 16.sp),
                        ),
                      ],
                    ),
                    SizedBox(height: 5.h),
                    Text(
                      "Maintain current weight",
                      style: StyleUtility.soraRegular7D7D7DTextStyle.copyWith(
                        fontSize: 16.sp,
                      ),
                    ),
                  ],
                ),
                Container(
                  padding: EdgeInsets.all(14.w),
                  decoration: BoxDecoration(color: ColorUtility.color001A09),
                  child: Text(
                    'Normal',
                    style: StyleUtility.soraRegularFFFFFTextStyle.copyWith(
                      color: ColorUtility.color00FF26,
                    ),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 22.h),
          BmiInfoWidget(),
        ],
      ),
    );
  }
}
