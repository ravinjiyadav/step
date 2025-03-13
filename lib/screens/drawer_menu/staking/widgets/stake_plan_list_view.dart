// ignore_for_file: unused_local_variable

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/screens/drawer_menu/staking/staking_controller.dart';
import 'package:step_app/screens/drawer_menu/staking/widgets/stake_plan_container.dart';
import 'package:step_app/utilities/app_notifier.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/image_utility.dart';
import 'package:step_app/utilities/style_utility.dart';

class StakePlanListView extends StatelessWidget {
  const StakePlanListView({super.key, required this.controller});

  final StakingController controller;

  @override
  Widget build(BuildContext context) {
    return Obx(() => Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Stake Plans",
              style: StyleUtility.soraBoldFBF8FFTextStyle
                  .copyWith(fontSize: 16.sp),
            ),
            sizedboxheight(15.h),
            SizedBox(
              height: 120.h,
              child: ListView.builder(
                shrinkWrap: true,
                itemCount:
                    controller.stakingModel.value.data?.stakingPlans?.length ??
                        0,
                scrollDirection: Axis.horizontal,
                itemBuilder: (context, i) {
                  final plan =
                      controller.stakingModel.value.data?.stakingPlans?[i];
                  return Row(
                    children: [
                      GestureDetector(
                        onTap: () {
                          if (plan?.status == 1) {
                            controller.selectIndex.value = i;
                          } else {
                            AppNotifier.showErrorSnackBar(
                                message:
                                    "You can only select the same staking plan once in a day.");
                          }
                        },
                        child: Obx(() {
                          final isSelected = controller.selectIndex.value == i;
                          return StakePlanContainer(
                            monthText: "${plan?.durationMonth ?? "0"}\nMonths",
                            percentText: "${plan?.apy ?? ""} %",
                            selectImg: plan?.status == 1
                                ? (isSelected
                                    ? ImageUtility.stakingGradientImg
                                    : ImageUtility.stakingImg)
                                : ImageUtility.stakingImg,
                          );
                        }),
                      ),
                      SizedBox(width: 10.w),
                    ],
                  );
                },
              ),
            ),
          ],
        ));
  }
}
