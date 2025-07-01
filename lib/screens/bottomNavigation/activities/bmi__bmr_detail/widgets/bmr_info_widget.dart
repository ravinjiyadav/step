import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:step_app/screens/bottomNavigation/activities/activities_controller.dart';
import 'package:step_app/screens/bottomNavigation/activities/bmi__bmr_detail/widgets/bmi_info_widget.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/style_utility.dart';

class BmrInfoWidget extends StatelessWidget {
  final ActivitiesController controller;
  const BmrInfoWidget({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    var data = controller.calculateHealthMetrix.value.data?.bmrTable;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: 16.h,),
        Text(
          'BMR Information',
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
          child: ListView.builder(
            padding: EdgeInsets.all(0),
            physics: NeverScrollableScrollPhysics(),
            itemCount: data?.length ?? 0,
            shrinkWrap: true,
            itemBuilder: (context, i) {
              return
              BMICommonContainerData(
                titleText:data?[i].level ?? "" ,
                valueText:
                    '${data?[i].calories} Calories/day',
              );
            },
          ),
        ),
      ],
    );
  }
}
