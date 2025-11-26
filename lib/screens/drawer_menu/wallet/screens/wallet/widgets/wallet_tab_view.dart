import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/screens/drawer_menu/wallet/controller/wallet_controller.dart';
import 'package:step_app/screens/drawer_menu/wallet/screens/history/business_coin/business_coin_wallet_hIstory_view.dart';
import 'package:step_app/screens/drawer_menu/wallet/screens/history/lagacy/legacy_wallet_history_view.dart';
import 'package:step_app/screens/drawer_menu/wallet/screens/history/business/business_wallet_history_screen.dart';
import 'package:step_app/screens/drawer_menu/wallet/screens/history/nft_box/nft_box_wallet_history_view.dart';
import 'package:step_app/screens/drawer_menu/wallet/screens/history/stepmint/step_wallet_history_screen.dart';
import 'package:step_app/screens/drawer_menu/wallet/screens/history/vesting/vesting_wallet_history_screen.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/utilities/text_size_utility.dart';

class WalletTabView extends StatelessWidget {
  final WalletController controller;

  WalletTabView({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: getWidth(),
            padding: EdgeInsets.all(8.sp),
            decoration: BoxDecoration(
              border: Border(
                bottom: BorderSide(
                  color: ColorUtility.color999999.withValues(alpha: 0.25),
                  width: 1.0,
                ),
                top: BorderSide(
                  color: ColorUtility.color999999.withValues(alpha: 0.25),
                  width: 1.0,
                ),
              ),
            ),
            child: Text(
              "Withdrawal History",
              textAlign: TextAlign.center,
              style: StyleUtility.ts16white400SoroFBF8FF,
            ),
          ),

          SizedBox(height: 15.h),

          WalletTabs(selectedTabIndex: controller.selectedTabIndex),

          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: controller.selectedTabIndex.value == 0
                ? LegacyWalletHistoryView()
                : controller.selectedTabIndex.value == 1
                ? NFTBoxWalletHistoryView()
                : controller.selectedTabIndex.value == 2
                ? BusinessCoinWalletHistoryView()
                : controller.selectedTabIndex.value == 3
                ? StepWalletHistoryScreen()
                : controller.selectedTabIndex.value == 4
                ? BusinessWalletHistoryScreen()
                : controller.selectedTabIndex.value == 5
                ? VestingWalletHistoryScreen()
                : Container(),
          ),
        ],
      );
    });
  }
}

class WalletTabs extends StatefulWidget {
  final RxInt selectedTabIndex;

  const WalletTabs({super.key, required this.selectedTabIndex});

  @override
  _WalletTabsState createState() => _WalletTabsState();
}

class _WalletTabsState extends State<WalletTabs> {
  final ScrollController _scrollController = ScrollController();

  // final RxInt selectedTabIndex = 1.obs;

  final List<String> tabs = [
    "Step Legacy Wallet",
 //   "Step Coin Wallet",
    "NFT Box Wallet",
    "Business Coin Wallet",
    "StepMint Wallet",
    "Business Wallet",
    "Vesting Wallet",
  ];

  void _onTabTap(int index) {
    widget.selectedTabIndex.value = index;

    /// Auto scroll to center selected tab
    final screenWidth = MediaQuery.of(context).size.width;
    final tabWidth = 120.w; // approx width of each tab
    final offset = (index * tabWidth) - (screenWidth / 2) + (tabWidth / 2);

    _scrollController.animateTo(
      offset.clamp(0, _scrollController.position.maxScrollExtent),
      duration: const Duration(milliseconds: 400),
      curve: Curves.easeInOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => SingleChildScrollView(
        controller: _scrollController,
        scrollDirection: Axis.horizontal,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
          child: Row(
            children: List.generate(tabs.length, (index) {
              final isSelected = widget.selectedTabIndex.value == index;
              return Padding(
                padding: EdgeInsets.only(right: 8.w),
                child: GestureDetector(
                  onTap: () => _onTabTap(index),
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 10.w,
                      vertical: 8.h,
                    ),

                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      gradient: isSelected ? gradient : disableGradient,
                      borderRadius: BorderRadius.circular(4.w),
                    ),
                    child: Text(
                      tabs[index],
                      style: StyleUtility.ts12white400SoroFBF8FF.copyWith(
                        fontSize: TextSizeUtility.textSize11.sp,
                        fontWeight: isSelected
                            ? FontWeight.w600
                            : FontWeight.w400,
                        color: isSelected
                            ? ColorUtility.colorFFFFF
                            : ColorUtility.colorDBDBDB,
                      ),
                    ),
                  ),
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}
