import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/routes/app_routes.dart';
import 'package:step_app/screens/drawer_menu/wallet/controller/wallet_controller.dart';
import 'package:step_app/screens/drawer_menu/wallet/screens/wallet/widgets/select_wallet_widget.dart';
import 'package:step_app/screens/enums/wallet_withdrawal_type.dart';
import 'package:step_app/utilities/app_strings.dart';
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
              //  padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 4.h),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Padding(
                      padding:  EdgeInsets.only(left: 5.w),
                      child: Text(
                        'Select Wallet',
                        style: StyleUtility.soraBoldFBF8FFTextStyle.copyWith(
                          fontSize: 16.sp,
                        ),
                      ),
                    ),

                    IconButton(onPressed: (){
                      Get.back();
                    }, icon: Icon(Icons.clear,
                    size: 25.sp,
                    color: Colors.white,))
                  ],
                ),
              ),
            ),

            SizedBox(height: 15.h),

            SelectWalletWidget(
              buttonTextFirst: "Withdraw",
              coinName: AppStrings.coinName,

              onButtonTap1: () {
                Get.back();
                Routes.withdrawScreen(WalletWithdrawalType.nftCoinWallet);
              },
              title: "Step Legacy Wallet",
              balance: controller.walletStatisticsMap.value.nftCoinBalance,
              buttonTextSecond: "Send",
              onButtonTap2: () {
                Get.back();
                Routes.sendCoinScreen(SendType.legacy);
              },
            ),

            SizedBox(height: 15.h),

            SelectWalletWidget(
              buttonTextFirst: "Withdraw",
              coinName: AppStrings.coinName,

              onButtonTap1: () {
                Get.back();
                Routes.withdrawScreen(WalletWithdrawalType.stepCoinWallet);
              },
              // title: "Step Coin Wallet",
              title: "NFT Box Wallet",
              balance: controller.walletStatisticsMap.value.stepCoinBalance,
              buttonTextSecond: "Send",
              onButtonTap2: () {
                Get.back();
                Routes.sendCoinScreen(SendType.nftBox);
              },
            ),

            SizedBox(height: 15.h),

            SelectWalletWidget(
              coinName: AppStrings.coinName,
            //  buttonTextFirst: "Transfer",
              buttonTextFirst: "Withdraw",
              onButtonTap1: () {

                Get.back();
                Routes.withdrawScreen(WalletWithdrawalType.referralWallet);

                // Get.back();
                // Routes.transferScreen(TransferType.businessCoinWallet);
              },
                title: "Business Coin Wallet",
              balance: controller.walletStatisticsMap.value.businessCoinBalance,
              buttonTextSecond: "Send",
              onButtonTap2: () {
                Get.back();
                Routes.sendCoinScreen(SendType.business);
              },
              // buttonTextThird: "Transfer",
              // onButtonTap3: (){
              //
              //   Get.back();
              //   Routes.transferScreen(TransferType.businessCoinWallet);
              // },
            ),



            SizedBox(height: 15.h),
            SelectWalletWidget(
              title: "Vesting Wallet",
              coinName: AppStrings.coinName,
              buttonTextFirst: "Staking History",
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
