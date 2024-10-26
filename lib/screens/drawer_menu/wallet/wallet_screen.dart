import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/screens/drawer_menu/wallet/wallet_controller.dart';
import 'package:step_app/screens/drawer_menu/wallet/wallet_widget.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/widgets/appbars/common_appbar.dart';
import 'package:step_app/widgets/no_data_found.dart';

class WalletScreen extends StatelessWidget {
  WalletScreen({super.key});
  final WalletController controller = Get.find();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: appbarOnlyTitleCenter("Wallet",
            centerTitle: false, isBackBtnShow: true),
        body: SafeArea(
            child: Stack(
          children: [
            SingleChildScrollView(
                child: Padding(
                    padding: EdgeInsets.all(8.w),
                    child: Obx(() => Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              sizedboxheight(10),
                              stepmintBalanceWalletContainer(controller),

                              mainBalanceWalletContainer(controller),
                              // sizedboxheight(24.h),
                              sizedboxheight(4.h),
                              const SingleChildScrollView(
                                scrollDirection: Axis.horizontal,
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceEvenly,
                                  children: [
                                    // comanContainerTransferWithdrawDeposit(
                                    //     "Transfer",
                                    //     ImageUtility.transferIcon,
                                    //     1,
                                    //     controller),
                                    // sizedboxWidth(5),
                                    // comanContainerTransferWithdrawDeposit(
                                    //     "Withdraw",
                                    //     ImageUtility.withdraw,
                                    //     2,
                                    //     controller),
                                    // sizedboxWidth(5),
                                    // sizedboxWidth(25),
                                    // comanContainerTransferWithdrawDeposit(
                                    //     "Deposit",
                                    //     ImageUtility.depositIcon,
                                    //     3,
                                    //     controller),
                                  ],
                                ),
                              ),
                              sizedboxheight(24.h),
                              Container(
                                width: getWidth(),
                                padding: EdgeInsets.all(8.sp),
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                      colors: ColorUtility
                                          .borderButtonColor20opacity),
                                  borderRadius: BorderRadius.circular(6.sp),
                                ),
                                child: Text(
                                  "Statistics",
                                  textAlign: TextAlign.center,
                                  style: StyleUtility.ts16white400SoroFBF8FF,
                                ),
                              ),
                              sizedboxheight(15.h),
                              SingleChildScrollView(
                                scrollDirection: Axis.horizontal,
                                child: Row(
                                  children: [
                                    statics(
                                        "${controller.walletStatisticsMap.value.stepReward} MNT",
                                        "Step Reward",
                                        1),
                                    sizedboxWidth(5),
                                    statics(
                                        deviceTypeIsIos()
                                            ? controller.walletStatisticsMap
                                                .value.referralAmount
                                            : "\$${controller.walletStatisticsMap.value.referralAmount}",
                                        "Referral Earning",
                                        2),
                                    sizedboxWidth(5),
                                    statics(
                                        deviceTypeIsIos()
                                            ? controller.walletStatisticsMap
                                                .value.matchingAmount
                                            : "\$${controller.walletStatisticsMap.value.matchingAmount}",
                                       // "Total Matching\nBonus",
                                        "Total Community\nRewards",
                                        3),
                                    sizedboxWidth(5),
                                  ],
                                ),
                              ),
                              sizedboxheight(25.h),
                              recentPurchase(controller)
                            ])))),
            Obx(() => controller.isLoadingTranfer.value
                ? circleProgressIndCustomDialogBehv()
                : Container()),

            Obx(() => controller.isLoadingMeta.value
                ? circleProgressIndCustomDialogBehv()
                : Container())
          ],
        )));
  }
}
