import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:step_app/screens/drawer_menu/vesting_wallet/widgets/stake_plan_container.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/style_utility.dart';

class StakePlanListView extends StatelessWidget {
  const StakePlanListView({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Stake Plans",
          style: StyleUtility.soraBoldFBF8FFTextStyle.copyWith(fontSize: 16.sp),
        ),
        sizedboxheight(15.h),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            StakePlanContainer(
              monthText: "12 M",
              percentText: "12 %",
            ),
            sizedboxWidth(5),
            StakePlanContainer(
              monthText: "24 M",
              percentText: "18 %",
            ),
            sizedboxWidth(5),
            StakePlanContainer(
              monthText: "36 M",
              percentText: "24 %",
            ),
            sizedboxWidth(5),
          ],
        ),
      ],
    );
  }
}
