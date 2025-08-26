import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/routes/app_routes.dart';
import 'package:step_app/screens/drawer_menu/wallet/controller/wallet_controller.dart';
import 'package:step_app/screens/drawer_menu/wallet/screens/wallet/widgets/wallet_select_widget.dart';
import 'package:step_app/screens/enums/wallet_withdrawal_type.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/style_utility.dart';

class SelectWithdrawWalletView extends StatelessWidget {
  final WalletController controller;

  const SelectWithdrawWalletView({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Container(
        decoration: BoxDecoration(
          color: ColorUtility.color0D0D0E,
          borderRadius: BorderRadius.only(
            topLeft: const Radius.circular(12.0),
            topRight: const Radius.circular(12.0),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.max,
          children: [
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.only(
                  topLeft: const Radius.circular(12.0),
                  topRight: const Radius.circular(12.0),
                ),
                gradient: LinearGradient(
                  colors: ColorUtility.blueGradientColor,
                ),
              ),
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
                child: Row(
                  children: [
                    SizedBox(width: 5.w),
                    Text(
                      'Select Wallet',
                      style: StyleUtility.soraBoldFBF8FFTextStyle.copyWith(
                        fontSize: 16.sp,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            SizedBox(height: 15.h),
            SelectWalletWidget(
              index: 1,
              buttonTextFirst: "Withdraw",
              onButtonTap1: () {
                Get.back();
                Routes.withdrawScreen(WalletWithdrawalType.stepWallet);
              },
              title: "NFT Box Wallet",
              balance: controller.walletStatisticsMap.value.stepWalletBalance,
            ),

            SizedBox(height: 15.h),
            SelectWalletWidget(
              index: 2,
              buttonTextFirst: "Migrate",

              onButtonTap1: () {
                Get.back();
                Routes.withdrawScreen(WalletWithdrawalType.stepWallet);
              },
              title: "StepMint Wallet",
              balance: controller.walletStatisticsMap.value.stepWalletBalance,
            ),
            SizedBox(height: 5.h),
            SizedBox(height: 15.h),
            SelectWalletWidget(
              buttonTextFirst: "Migrate",

              onButtonTap1: () {
                Get.back();
                Routes.withdrawScreen(WalletWithdrawalType.referralWallet);
              },
              buttonTextSecond: "Transfer",
              onButtonTap2: () {
                Get.back();
                Routes.transferScreen();
              },
              title: "Business Wallet ",
              balance:
                  controller.walletStatisticsMap.value.referralWalletBalance,
            ),
            SizedBox(height: 5.h),
            SizedBox(height: 15.h),
            SelectWalletWidget(
              title: "Vesting Wallet",
              index: 3,
              buttonTextFirst: "Stake",
              onButtonTap1: () {
                Get.back();
                Routes.stakingScreen();
              },
              buttonTextSecond: "View Details",
              onButtonTap2: () {
                Get.back();
                Routes.vestingAmountTransferScreen();
              },
              balance:
                  controller.walletStatisticsMap.value.vestingWalletBalance,
            ),
            SizedBox(height: 45.h),
          ],
        ),
      ),
    );
  }
}
