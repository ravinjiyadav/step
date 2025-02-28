import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/logger/app_logger.dart';
import 'package:step_app/screens/drawer_menu/wallet/controller/referral_wallet_history_controller.dart';
import 'package:step_app/screens/drawer_menu/wallet/controller/step_wallet_history_controller.dart';
import 'package:step_app/screens/drawer_menu/wallet/controller/vesting_wallet_history_controller.dart';
import 'package:step_app/screens/drawer_menu/wallet/controller/wallet_controller.dart';
import 'package:step_app/screens/drawer_menu/wallet/screens/wallet/wallet_tab_view.dart';
import 'package:step_app/screens/drawer_menu/wallet/screens/wallet/wallet_view.dart';
import 'package:step_app/screens/drawer_menu/wallet/widgets/statics_widget.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/widgets/appbars/common_appbar.dart';
import 'package:step_app/widgets/no_data_found.dart';

class WalletScreen extends StatefulWidget {
  WalletScreen({super.key});

  @override
  State<WalletScreen> createState() => _WalletScreenState();
}

class _WalletScreenState extends State<WalletScreen> {
  final WalletController controller = Get.find();

  final StepWalletHistoryController stepWalletHistoryController = Get.find();
  final ReferralWalletHistoryController referralWalletHistoryController =
      Get.find();
  final VestingWalletHistoryController vestingWalletHistoryController =
      Get.find();

  final ScrollController scrollController = ScrollController();

  @override
  void initState() {
    super.initState();

    scrollController.addListener(() {
      if (scrollController.position.pixels ==
              scrollController.position.maxScrollExtent &&
          !controller.isLoading.value) {
        AppLogger.logD("Fetch Next index ${controller.selectedTabIndex.value}");

        // Check which tab is currently active and fetch the correct data
        switch (controller.selectedTabIndex.value) {
          case 1:
            stepWalletHistoryController.fetchWithdrawHistory(); // Step History
            break;
          case 2:
            referralWalletHistoryController
                .fetchWithdrawHistory(); // Referral History
            break;
          case 3:
            vestingWalletHistoryController
                .fetchVestingWalletHistory(); // Vesting History
            break;
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: appbarOnlyTitleCenter("Wallet",
            centerTitle: false, isBackBtnShow: true),
        body: SafeArea(
            child: Stack(
          children: [
            Obx(
              () => controller.isLoading.value
                  ? circleProgressIndCustom()
                  : SingleChildScrollView(
                      controller: scrollController,
                      child: Padding(
                          padding: EdgeInsets.all(8.w),
                          child: Obx(() => Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    sizedboxheight(10),
                                    WalletView(controller: controller),
                                    sizedboxheight(24.h),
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
                                    sizedboxheight(25.h),
                                    WalletTabView(
                                      controller: controller,
                                    )
                                  ])))),
            ),
            Obx(() => controller.isLoadingMeta.value
                ? circleProgressIndCustomDialogBehv()
                : Container())
          ],
        )));
  }
}
