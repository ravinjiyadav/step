import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:step_app/screens/drawer_menu/wallet/controller/wallet_controller.dart';
import 'package:step_app/screens/drawer_menu/wallet/screens/wallet/widgets/statics_widget.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/image_utility.dart';
import 'package:step_app/utilities/style_utility.dart';

class StaticsListView extends StatelessWidget {
  final WalletController controller;

  const StaticsListView({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          height: 198.h,
          decoration: BoxDecoration(
              image: DecorationImage(
                  image: ExactAssetImage(
            ImageUtility.commonFooterBgImg,
            // ImageUtility.dashboardFooterGif,
          ))),
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 24.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Statistics",
                style: StyleUtility.soraBoldFBF8FFTextStyle
                    .copyWith(fontSize: 16.sp),
              ),
              sizedboxheight(16.h),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    StaticsWidget(
                      text: controller.walletStatisticsMap.value.stepReward,
                      buttonText: "Step \nRewards",
                    ),
                    sizedboxWidth(10.w),
                    StaticsWidget(
                      text: controller.walletStatisticsMap.value.referralAmount,
                      buttonText: "Referral \nRewards",
                    ),
                    sizedboxWidth(10.w),
                    StaticsWidget(
                      text: controller.walletStatisticsMap.value.matchingAmount,
                      buttonText: "Community \nRewards",
                    ),
                    sizedboxWidth(10.w),
                    StaticsWidget(
                      text: controller.walletStatisticsMap.value.loyaltyEarning,
                      buttonText: "Walker Loyalty \nRewards",
                    ),
                    sizedboxWidth(10.w),
                    StaticsWidget(
                      text: controller.walletStatisticsMap.value.totalWithdraw,
                      buttonText: "Total \nWithdrawn",
                    ),
                    sizedboxWidth(5),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
