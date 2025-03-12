import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:step_app/logger/app_logger.dart';
import 'package:step_app/screens/drawer_menu/staking/staking_controller.dart';
import 'package:step_app/screens/drawer_menu/staking/widgets/stake_plan_container.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/image_utility.dart';
import 'package:step_app/utilities/style_utility.dart';

class StakePlanListView extends StatelessWidget {
  const StakePlanListView({super.key, required this.controller});

  final StakingController controller;

  @override
  Widget build(BuildContext context) {
    AppLogger.logD(
        "controller.stakingModel.value.data?.stakingPlans?.length  ${controller.stakingModel.value.data?.vestingBalance}");
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Stake Plans",
          style: StyleUtility.soraBoldFBF8FFTextStyle.copyWith(fontSize: 16.sp),
        ),
        sizedboxheight(15.h),
        // Row(
        //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
        //   children: [
        //     GestureDetector(
        //       onTap: () {
        //         controller.selectIndex.value = 1;
        //       },
        //       child: StakePlanContainer(
        //         monthText: "${controller.stakingModel.value.data?.stakingPlans ?? "0.00"}\nMonths",
        //         percentText: "12 %",
        //         selectImg: controller.selectIndex.value == 1
        //             ? ImageUtility.stakingGradientImg
        //             : ImageUtility.stakingImg,
        //       ),
        //     ),
        //     sizedboxWidth(5),
        //     GestureDetector(
        //       onTap: () {
        //         controller.selectIndex.value = 2;
        //       },
        //       child: StakePlanContainer(
        //         monthText: "24\nMonths",
        //         percentText: "18 %",
        //         selectImg: controller.selectIndex.value == 2
        //             ? ImageUtility.stakingGradientImg
        //             : ImageUtility.stakingImg,
        //       ),
        //     ),
        //     sizedboxWidth(5),
        //     GestureDetector(
        //       onTap: () {
        //         controller.selectIndex.value = 3;
        //       },
        //       child: StakePlanContainer(
        //         monthText: "36\nMonths",
        //         percentText: "24 %",
        //         selectImg: controller.selectIndex.value == 3
        //             ? ImageUtility.stakingGradientImg
        //             : ImageUtility.stakingImg,
        //       ),
        //     ),
        //     sizedboxWidth(5),
        //   ],
        // )

        SizedBox(
          height: 120.h,
          child: ListView.builder(
              shrinkWrap: true,
              itemCount:
                 3 ?? 0,
              scrollDirection: Axis.horizontal,
              itemBuilder: (context, i) {
                return Row(
                  children: [
                    GestureDetector(
                      onTap: () {
                        controller.selectIndex.value = 1;
                      },
                      child: StakePlanContainer(
                        monthText:
                            "${controller.stakingModel.value.data?.stakingPlans?[i].durationMonth ?? "12"}\nMonths",
                        percentText: "12 %",
                        selectImg: controller.selectIndex.value == 1
                            ? ImageUtility.stakingGradientImg
                            : ImageUtility.stakingImg,
                      ),
                    ),
                    SizedBox(
                      width: 10.w,
                    ),
                  ],
                );
              }),
        )
      ],
    );
  }
}
