import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:step_app/screens/drawer_menu/wallet/controller/wallet_controller.dart';
import 'package:step_app/screens/drawer_menu/wallet/screens/wallet/widgets/statics_widget.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/style_utility.dart';

// class StaticsListView extends StatelessWidget {
//   final WalletController controller;

//   const StaticsListView({super.key, required this.controller});

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: EdgeInsets.symmetric(
//         horizontal: 16.w,
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text(
//             "Statistics",
//             style:
//                 StyleUtility.soraBoldFBF8FFTextStyle.copyWith(fontSize: 16.sp),
//           ),
//           sizedboxheight(16.h),
//           SingleChildScrollView(
//             scrollDirection: Axis.horizontal,
//             child: Row(
//               children: [





//                 StaticsWidget(
//                   text: controller.walletStatisticsMap.value.stepReward,
//                   buttonText: "Step\nRewards",
//                 ),
//                 sizedboxWidth(10.w),
//                 StaticsWidget(
//                   text: controller.walletStatisticsMap.value.referralAmount,
//                   buttonText: "Referral\nRewards",
//                 ),
//                 sizedboxWidth(10.w),
//                 StaticsWidget(
//                   text: controller.walletStatisticsMap.value.matchingAmount,
//                   buttonText: "Community\nRewards",
//                 ),
//                 sizedboxWidth(10.w),
//                 StaticsWidget(
//                   text: controller.walletStatisticsMap.value.loyaltyEarning,
//                   buttonText: "Walker Loyalty\nRewards",
//                 ),
//                 sizedboxWidth(10.w),
//                 StaticsWidget(
//                   text: controller.walletStatisticsMap.value.totalWithdraw,
//                   buttonText: "Total\nWithdrawn",
//                 ),
//                 sizedboxWidth(10.w),
//                 StaticsWidget(
//                   text: controller.walletStatisticsMap.value.migrationAmount,
//                   buttonText: "Released\ncoin",
//                 ),
//                 sizedboxWidth(10.w),
//                 StaticsWidget(
//                   text: controller.walletStatisticsMap.value.migrationRequest,
//                   buttonText: "Migrated\nToken",
//                 ),
//                 sizedboxWidth(5.w),

//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

class StaticsListView extends StatelessWidget {
  final WalletController controller;

  const StaticsListView({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Statistics",
            style: StyleUtility.soraBoldFBF8FFTextStyle.copyWith(
              fontSize: 16.sp,
            ),
          ),
          sizedboxheight(16.h),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                StaticsWidget(
                  isAnantVisible: true,
                  isMntVisible: true,
                  anantText:
                      controller.walletStatisticsMap.value.stepEarningAnant,
                  text: controller.walletStatisticsMap.value.stepReward,
                  title: "Step\nRewards",
                ),
                sizedboxWidth(10.w),
                StaticsWidget(
                  isAnantVisible: true,
                  isMntVisible: true,
                  anantText:
                      controller.walletStatisticsMap.value.referralEarningAnant,
                  text: controller.walletStatisticsMap.value.referralAmount,
                  title: "Referral\nRewards",
                ),
                sizedboxWidth(10.w),
                StaticsWidget(
                  isAnantVisible: true,
                  isMntVisible: true,
                  anantText:
                      controller.walletStatisticsMap.value.matchingEarningAnant,
                  text: controller.walletStatisticsMap.value.matchingAmount,
                  title: "Community\nRewards",
                ),
                sizedboxWidth(10.w),
                StaticsWidget(
                  isMntVisible: true,
                  text: controller.walletStatisticsMap.value.loyaltyEarning,
                  title: "Walker Loyalty\nRewards",
                ),
                sizedboxWidth(10.w),
                StaticsWidget(
                  isAnantVisible: true,
                  isMntVisible: true,
                  anantText: controller.walletStatisticsMap.value.withdrawAnant,
                  text: controller.walletStatisticsMap.value.withdrawMnt,
                  // controller.walletStatisticsMap.value.totalWithdraw,
                  title: "Total\nWithdrawn",
                ),
                sizedboxWidth(10.w),
                StaticsWidget(
                  isMntVisible: true,
                  text: controller.walletStatisticsMap.value.migrationRequest,
                  title: "Migrated\nToken",
                ),
                sizedboxWidth(10.w),
                StaticsWidget(
                  isAnantVisible: true,
                  anantText:
                  controller.walletStatisticsMap.value.migrationAmount,
                  title: "Released\ncoin",
                ),
                sizedboxWidth(5.w),
              ],
            ),
          ),

          // SingleChildScrollView(
          //   scrollDirection: Axis.horizontal,
          //   child: Row(
          //     children: [
          //       StaticsWidget(
          //         text: controller.walletStatisticsMap.value.stepReward,
          //         buttonText: "Step\nRewards",
          //       ),
          //       sizedboxWidth(10.w),
          //       StaticsWidget(
          //         text: controller.walletStatisticsMap.value.referralAmount,
          //         buttonText: "Referral\nRewards",
          //       ),
          //       sizedboxWidth(10.w),
          //       StaticsWidget(
          //         text: controller.walletStatisticsMap.value.matchingAmount,
          //         buttonText: "Community\nRewards",
          //       ),
          //       sizedboxWidth(10.w),
          //       StaticsWidget(
          //         text: controller.walletStatisticsMap.value.loyaltyEarning,
          //         buttonText: "Walker Loyalty\nRewards",
          //       ),
          //       sizedboxWidth(10.w),
          //       StaticsWidget(
          //         text: controller.walletStatisticsMap.value.totalWithdraw,
          //         buttonText: "Total\nWithdrawn",
          //       ),
          //       sizedboxWidth(10.w),
          //       StaticsWidget(
          //         text: controller.walletStatisticsMap.value.migrationAmount,
          //         buttonText: "Released\ncoin",
          //       ),
          //       sizedboxWidth(10.w),
          //       StaticsWidget(
          //         text: controller.walletStatisticsMap.value.migrationRequest,
          //         buttonText: "Migrated\nToken",
          //       ),
          //       sizedboxWidth(5.w),
          //     ],
          //   ),
          // ),
        ],
      ),
    );
  }
}
