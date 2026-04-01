import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/networking/uitil_function.dart';
import 'package:step_app/routes/app_routes.dart';
import 'package:step_app/screens/drawer_menu/wallet/controller/wallet_controller.dart';
import 'package:step_app/screens/drawer_menu/wallet/screens/wallet/widgets/select_wallet_widget.dart';
import 'package:step_app/screens/enums/wallet_withdrawal_type.dart';
import 'package:step_app/utilities/app_notifier.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/style_utility.dart';

class MigrateWalletView extends StatelessWidget {
  final WalletController controller;

  const MigrateWalletView({super.key, required this.controller});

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
               // padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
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
              buttonTextFirst: "Migrate",
              coinName: "MNT",

              onButtonTap1: () {
                if (apiPeramDouble(
                      controller.walletStatisticsMap.value.stepWalletBalance,
                    ) >
                    0) {
                  Get.back();
                  Routes.migrateScreen(WalletMigrateType.stepWallet);
                }
              },
              title: "StepMint Wallet",
              balance: controller.walletStatisticsMap.value.stepWalletBalance,
            ),

            SizedBox(height: 15.h),

            SelectWalletWidget(
              buttonTextFirst: "Migrate",
              coinName: "MNT",
              onButtonTap1: () {
                if (apiPeramDouble(
                      controller
                          .walletStatisticsMap
                          .value
                          .referralWalletBalance,
                    ) >
                    0) {
                  Get.back();
                  Routes.migrateScreen(WalletMigrateType.referralWallet);
                }
              },

              title: "Business Wallet ",
              // buttonTextSecond: "Transfer",
              // onButtonTap2: () {
              //   Get.back();
              //   Routes.transferScreen(TransferType.businessWallet);
              // },
              balance:
                  controller.walletStatisticsMap.value.referralWalletBalance,
            ),
            SizedBox(height: 45.h),
          ],
        ),
      ),
    );
  }
}
