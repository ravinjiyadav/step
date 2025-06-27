import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:step_app/screens/bottomNavigation/activities/activities_controller.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/style_utility.dart';

class BmiInfoWidget extends StatelessWidget {
  final ActivitiesController controller;
  const BmiInfoWidget({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    var data = controller.calculateHealthMetrix.value.data?.bmi;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 16.h,),
          Text(
            'BMI Information',
            style: StyleUtility.soraSemiBoldFFFFFTextStyle.copyWith(
              fontSize: 16.sp,
            ),
          ),
          SizedBox(height: 14.h),
          Container(
            padding: EdgeInsets.all(10.w),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(11.sp),
              color: ColorUtility.color000000.withAlpha(10),
              border: Border.all(color: ColorUtility.color434343, width: 0.91),
            ),
            child: Column(
              children: [
                BMICommonContainerData(
                  titleText: 'Healthy BMI range',
                  valueText:
                      '${data?.healthyRange?.min.toString() ?? ''} kg/m² - ${data?.healthyRange?.max.toString() ?? ''} kg/m²',
                ),

                BMICommonContainerData(
                  titleText: 'Healthy weight for the height',
                  valueText:
                      '${data?.healthyWeightRangeKg?.min.toString() ?? ''} kg - ${data?.healthyWeightRangeKg?.max.toString() ?? ''} kg',
                ),

                BMICommonContainerData(
                  titleText: 'BMI Prime',
                  valueText: data?.prime.toString() ?? '',
                ),

                BMICommonContainerData(
                  titleText: 'Ponderal Index',
                  valueText: '${data?.ponderalIndex.toString() ?? ''} kg/m³',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class BMICommonContainerData extends StatelessWidget {
  final String titleText;
  final String valueText;
  const BMICommonContainerData({
    super.key,
    required this.titleText,
    required this.valueText,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(top: 7.h, bottom: 5.h),
      width: double.infinity,
      padding: EdgeInsets.all(8.w),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(4.r),
        gradient: LinearGradient(
          colors: ColorUtility.borderButtonColor10opacity,
        ),
        border: Border.all(
          color: ColorUtility.colorFFFFF.withValues(alpha: 0.50),
          width: 0.5,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            titleText,
            style: StyleUtility.soraRegularDBDBDBTextStyle.copyWith(
              // color: ColorUtility.colorE8E8E8,
              fontSize: 12.sp,
            ),
          ),
          SizedBox(height: 10.h),
          Text(
            valueText,
            style: StyleUtility.soraSemiBoldFFFFFTextStyle.copyWith(
              // color: titleText == "Rank :"
              //     ? ColorUtility.color56E3FF
              //     : ColorUtility.colorE8E8E8,
              fontSize: 14.sp,
            ),
          ),
        ],
      ),
    );
  }
}
