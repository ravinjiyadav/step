import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:step_app/screens/drawer_menu/wallet/controller/wallet_controller.dart';
import 'package:step_app/screens/drawer_menu/wallet/screens/wallet/widgets/statics_widget.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/style_utility.dart';

class StaticsListView extends StatelessWidget {
  final WalletController controller;

  const StaticsListView({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [

        Text(
          "Statistics",
          style: StyleUtility
              .soraBoldFBF8FFTextStyle
              .copyWith(fontSize: 16.sp),
        ),
        sizedboxheight(15.h),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              StaticsWidget(
                  text: controller
                      .walletStatisticsMap
                      .value
                      .stepReward,
                  buttonText: "Step Rewards",
                  index: 1),
              sizedboxWidth(5),
              StaticsWidget(
                  text: controller
                      .walletStatisticsMap
                      .value
                      .referralAmount,
                  buttonText: "Referral Rewards",
                  index: 2),
              sizedboxWidth(5),
              StaticsWidget(
                  text: controller
                      .walletStatisticsMap
                      .value
                      .matchingAmount,
                  buttonText: "Community Rewards",
                  index: 3),
              sizedboxWidth(5),
              StaticsWidget(
                  text: controller
                      .walletStatisticsMap
                      .value
                      .loyaltyEarning,
                  buttonText:
                  "Walker Loyalty \nRewards",
                  index: 4),
              sizedboxWidth(5),
              StaticsWidget(
                  text: controller
                      .walletStatisticsMap
                      .value
                      .totalWithdraw,
                  buttonText: "Total Withdrawals",
                  index: 5),
              sizedboxWidth(5),
            ],
          ),
        ),
      ],
    );
  }
}
