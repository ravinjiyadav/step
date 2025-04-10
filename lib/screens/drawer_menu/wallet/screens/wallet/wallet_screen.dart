import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/logger/app_logger.dart';
import 'package:step_app/screens/bottomNavigation/common_header/common_menu_header.dart';
import 'package:step_app/screens/drawer_menu/wallet/controller/referral_wallet_history_controller.dart';
import 'package:step_app/screens/drawer_menu/wallet/controller/step_wallet_history_controller.dart';
import 'package:step_app/screens/drawer_menu/wallet/controller/vesting_wallet_history_controller.dart';
import 'package:step_app/screens/drawer_menu/wallet/controller/wallet_controller.dart';
import 'package:step_app/screens/drawer_menu/wallet/screens/wallet/widgets/statics_list_view.dart';
import 'package:step_app/screens/drawer_menu/wallet/screens/wallet/widgets/wallet_tab_view.dart';
import 'package:step_app/screens/drawer_menu/wallet/screens/wallet/widgets/wallet_view.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/image_utility.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/utilities/text_size_utility.dart';
import 'package:step_app/widgets/custom_html_widget.dart';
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

    controller.refreshPage();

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
        //  appBar: appbarOnlyTitleCenter("Wallet"),
        body: SafeArea(
            child: Column(
      children: [
        SizedBox(height: 5.h),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: CommonMenuHeader(),
        ),
        Expanded(
          child: Stack(
            children: [
              Obx(
                () => controller.isLoading.value
                    ? circleProgressIndCustom()
                    : Stack(
                        children: [
                          // Container(
                          //   alignment: Alignment.center,
                          //   child: SizedBox(
                          //     height: 200.h,
                          //     child: Image.asset(
                          //       ImageUtility.commonFooterBgImg,
                          //       fit: BoxFit.fill,
                          //     ),
                          //   ),
                          // ),
                          SingleChildScrollView(
                              controller: scrollController,
                              child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    SizedBox(
                                      height: 5.h,
                                    ),
                                    Padding(
                                      padding: EdgeInsets.symmetric(
                                          horizontal: 16.w),
                                      child: WalletView(controller: controller),
                                    ),
                                    sizedboxheight(24.h),
                                    StaticsListView(controller: controller),
                                    sizedboxheight(25),
                                    Padding(
                                      padding: EdgeInsets.symmetric(
                                          horizontal: 16.w),
                                      child: Text(
                                        "Terms & Conditions ",
                                        textAlign: TextAlign.center,
                                        style: StyleUtility
                                            .soraSemiBoldWhiteTextStyle
                                            .copyWith(
                                          fontSize:
                                              TextSizeUtility.textSize14.sp,
                                        ),
                                      ),
                                    ),
                                    sizedboxheight(2),
                                    CustomHtmlWidget(
                                      data: controller.walletStatisticsMap.value
                                          .termsCondition,
                                    ),
                                    // Text(
                                    //   controller.walletStatisticsMap.value
                                    //       .termsCondition,
                                    //   style: StyleUtility.ts12white400Soro
                                    //       .copyWith(
                                    //           color: ColorUtility.color999999),
                                    // ),
                                    sizedboxheight(25.h),
                                    WalletTabView(
                                      controller: controller,
                                    )
                                  ])),
                        ],
                      ),
              ),
              Obx(() => controller.isLoadingMeta.value
                  ? circleProgressIndCustomDialogBehv()
                  : Container())
            ],
          ),
        ),
      ],
    )));
  }
}
