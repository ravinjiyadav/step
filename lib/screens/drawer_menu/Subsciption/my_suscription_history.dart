import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:step_app/widgets/appbars/common_appbar.dart';

class MySubscriptionHistory extends StatelessWidget {
  const MySubscriptionHistory({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: appbarOnlyTitleCenter("Transaction",
          centerTitle: false, isBackBtnShow: true),
      body:
          // Obx(
          //   () => controller.isLoading.value
          //       ? circleProgressIndCustom()
          //       :
          Padding(padding: EdgeInsets.all(14.w), child: Container()),
      // )
    );
  }
}

// Widget transactionHistory(){
//   return Obx(
//     () => controller.isLoading.value
//         ? circleProgressIndCustom()
//         : controller.stepRewardHistoryList.isEmpty
//             ? noDataFound()
//             : ListView.builder(
//                 itemCount: controller.stepRewardHistoryList.length,
//                 shrinkWrap: true,
//                 itemBuilder: (context, i) {
//                   StepRewardHistoryModel stepRewardHistoryModel =
//                       controller.stepRewardHistoryList[i];
//                   return Container(
//                     padding: EdgeInsets.all(10.w),
//                     margin: EdgeInsets.only(top: 15.h),
//                     decoration: BoxDecoration(
//                         border:
//                             Border.all(color: Colors.white.withOpacity(0.2)),
//                         borderRadius: BorderRadius.circular(8.0),
//                         gradient: LinearGradient(
//                             colors: ColorUtility.borderButtonColor)),
//                     child: Column(
//                       children: [
//                         sizedboxheight(5.h),
//                         Row(
//                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                           children: [
//                             Column(
//                               crossAxisAlignment: CrossAxisAlignment.start,
//                               children: [
//                                 Text(
//                                   "Unique Nft Id",
//                                   style: StyleUtility.soraRegular2F3034TextStyle
//                                       .copyWith(
//                                           color: ColorUtility.color999999,
//                                           fontSize:
//                                               TextSizeUtility.textSize12.sp),
//                                 ),
//                                 SizedBox(
//                                   height: 7.h,
//                                 ),
//                                 Text(
//                                   stepRewardHistoryModel.uniqueId,
//                                   style: StyleUtility.soraRegular2F3034TextStyle
//                                       .copyWith(
//                                           color: ColorUtility.colorD0D0D0,
//                                           fontSize:
//                                               TextSizeUtility.textSize14.sp),
//                                 ),
//                               ],
//                             ),
//                             Column(
//                               crossAxisAlignment: CrossAxisAlignment.end,
//                               children: [
//                                 Text(
//                                   "Date",
//                                   style: StyleUtility.soraRegular2F3034TextStyle
//                                       .copyWith(
//                                           color: ColorUtility.color999999,
//                                           fontSize:
//                                               TextSizeUtility.textSize12.sp),
//                                 ),
//                                 SizedBox(
//                                   height: 7.h,
//                                 ),
//                                 Text(
//                                   stepRewardHistoryModel.datetime,
//                                   style: StyleUtility.soraRegular2F3034TextStyle
//                                       .copyWith(
//                                           color: ColorUtility.colorD0D0D0,
//                                           fontSize:
//                                               TextSizeUtility.textSize14.sp),
//                                 ),
//                               ],
//                             ),
//                           ],
//                         ),
//                         Divider(
//                           color: ColorUtility.color999999.withOpacity(0.20),
//                         ),
//                         Row(
//                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                           children: [
//                             Column(
//                               crossAxisAlignment: CrossAxisAlignment.start,
//                               children: [
//                                 Text(
//                                   "MNT Reward",
//                                   style: StyleUtility.soraRegular2F3034TextStyle
//                                       .copyWith(
//                                           color: ColorUtility.color999999,
//                                           fontSize:
//                                               TextSizeUtility.textSize12.sp),
//                                 ),
//                                 SizedBox(
//                                   height: 7.h,
//                                 ),
//                                 Text(
//                                   stepRewardHistoryModel.amount,
//                                   style: StyleUtility.soraRegular2F3034TextStyle
//                                       .copyWith(
//                                           color: ColorUtility.colorD0D0D0,
//                                           fontSize:
//                                               TextSizeUtility.textSize14.sp),
//                                 ),
//                               ],
//                             ),
//                             Column(
//                               crossAxisAlignment: CrossAxisAlignment.end,
//                               children: [
//                                 Text(
//                                   "Step Count",
//                                   style: StyleUtility.soraRegular2F3034TextStyle
//                                       .copyWith(
//                                           color: ColorUtility.color999999,
//                                           fontSize:
//                                               TextSizeUtility.textSize12.sp),
//                                 ),
//                                 SizedBox(
//                                   height: 7.h,
//                                 ),
//                                 Text(
//                                   stepRewardHistoryModel.steps.toString(),
//                                   style: StyleUtility.soraRegular2F3034TextStyle
//                                       .copyWith(
//                                           color: ColorUtility.colorD0D0D0,
//                                           fontSize:
//                                               TextSizeUtility.textSize14.sp),
//                                 ),
//                               ],
//                             )
//                           ],
//                         ),
//                         Divider(
//                           color: ColorUtility.color999999.withOpacity(0.20),
//                         ),
//                       ],
//                     ),
//                   );
//                 }),
//   );

// }