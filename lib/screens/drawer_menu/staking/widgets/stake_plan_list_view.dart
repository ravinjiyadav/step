import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:step_app/screens/drawer_menu/staking/widgets/stake_plan_container.dart';
import 'package:step_app/utilities/color_utility.dart';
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
            InkWell(
              onTap: () {},
              child: StakePlanContainer(
                monthText: "12 M",
                percentText: "12 %",
                gradient:
                    LinearGradient(colors: ColorUtility.blueGradientColor),
              ),
            ),
            sizedboxWidth(5),
            InkWell(
              onTap: () {},
              child: StakePlanContainer(
                monthText: "24 M",
                percentText: "18 %",
                gradient:
                    LinearGradient(colors: ColorUtility.borderButtonColor),
              ),
            ),
            sizedboxWidth(5),
            InkWell(
              onTap: () {},
              child: StakePlanContainer(
                monthText: "36 M",
                percentText: "24 %",
                gradient:
                    LinearGradient(colors: ColorUtility.borderButtonColor),
              ),
            ),
            sizedboxWidth(5),
          ],
        ),
      ],
    );
  }
}
