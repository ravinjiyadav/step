import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/screens/drawer_menu/wallet/controller/step_wallet_history_controller.dart';
import 'package:step_app/screens/drawer_menu/wallet/model/step_wallet_history_model.dart';
import 'package:step_app/screens/drawer_menu/wallet/screens/history/referral_wallet_history_screen.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/utilities/text_size_utility.dart';
import 'package:step_app/widgets/no_data_found.dart';

class StepWalletHistoryScreen extends StatefulWidget {
  const StepWalletHistoryScreen({super.key});

  @override
  State<StepWalletHistoryScreen> createState() =>
      _StepWalletHistoryScreenState();
}

class _StepWalletHistoryScreenState extends State<StepWalletHistoryScreen> {
  StepWalletHistoryController controller = Get.find();

  @override
  void initState() {
    super.initState();
    controller.fetchWithdrawHistory();
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (controller.isLoading.value && controller.walletHistoryList.isEmpty) {
        return SizedBox(height: 200,child: circleProgressIndCustom());
      }

      if (!controller.isLoading.value && controller.walletHistoryList.isEmpty) {
        return noDataFound(topPadding: 20.h);
      }

      return ListView.builder(
        shrinkWrap: true,
        physics: NeverScrollableScrollPhysics(),
        itemCount: controller.walletHistoryList.length +
            (controller.hasMore.value ? 1 : 0),
        itemBuilder: (context, index) {
          if (index == controller.walletHistoryList.length &&
              controller.walletHistoryList.isNotEmpty) {
            return SizedBox(height: 200, child: circleProgressIndCustom());
          }

          History data = controller.walletHistoryList[index];

          return StepReferralWidget(data: data);
          // return Container(
          //   margin: EdgeInsets.only(top: 20.0),
          //   decoration: BoxDecoration(
          //     color: ColorUtility.color151515,
          //     borderRadius: BorderRadius.circular(8.0),
          //   ),
          //   child: Column(
          //     children: [
          //       Container(
          //         height: 24.h,
          //         padding: EdgeInsets.symmetric(
          //           horizontal: 10.w,
          //         ),
          //         alignment: Alignment.center,
          //         decoration: BoxDecoration(
          //             borderRadius: BorderRadius.only(
          //               topRight: Radius.circular(8.w),
          //               topLeft: Radius.circular(8.w),
          //             ),
          //             gradient: LinearGradient(
          //                 colors: ColorUtility.borderColor30opacity)),
          //         child: Row(
          //           children: [
          //             Text(
          //               "Type $index",
          //               style: StyleUtility.soraRegular999999TextStyle
          //                   .copyWith(fontSize: TextSizeUtility.textSize10.sp),
          //             ),
          //             SizedBox(
          //               width: 7.w,
          //             ),
          //             Text(
          //               data.type ?? "",
          //               style: StyleUtility.soraRegular2F3034TextStyle.copyWith(
          //                   color: ColorUtility.colorFBF8FF,
          //                   fontSize: TextSizeUtility.textSize10.sp),
          //             )
          //           ],
          //         ),
          //       ),
          //       Padding(
          //         padding: EdgeInsets.all(8.w),
          //         child: Row(
          //           mainAxisAlignment: MainAxisAlignment.spaceBetween,
          //           children: [
          //             Column(
          //               crossAxisAlignment: CrossAxisAlignment.start,
          //               children: [
          //                 Text(
          //                   "Requested Date",
          //                   style: StyleUtility.soraRegular999999TextStyle
          //                       .copyWith(
          //                           fontSize: TextSizeUtility.textSize10.sp),
          //                 ),
          //                 SizedBox(
          //                   height: 2.h,
          //                 ),
          //                 Text(
          //                   data.requestedDate ?? "",
          //                   style: StyleUtility.soraRegular2F3034TextStyle
          //                       .copyWith(
          //                           color: ColorUtility.colorFBF8FF,
          //                           fontSize: TextSizeUtility.textSize12.sp),
          //                 ),
          //               ],
          //             ),
          //             Column(
          //               crossAxisAlignment: CrossAxisAlignment.start,
          //               children: [
          //                 Text(
          //                   "Approved Date",
          //                   style: StyleUtility.soraRegular999999TextStyle
          //                       .copyWith(
          //                           fontSize: TextSizeUtility.textSize10.sp),
          //                 ),
          //                 SizedBox(
          //                   height: 7.h,
          //                 ),
          //                 Text(
          //                   data.status?.toLowerCase() == 'rejected' ||
          //                           data.status?.toLowerCase() == 'pending'
          //                       ? "NA"
          //                       : data.approvedDate ?? "",
          //                   style: StyleUtility.soraRegular2F3034TextStyle
          //                       .copyWith(
          //                           color: ColorUtility.colorFBF8FF,
          //                           fontSize: TextSizeUtility.textSize12.sp),
          //                 )
          //               ],
          //             ),
          //             Column(
          //               crossAxisAlignment: CrossAxisAlignment.end,
          //               children: [
          //                 Text(
          //                   "Status",
          //                   style: StyleUtility.soraRegular999999TextStyle
          //                       .copyWith(
          //                           fontSize: TextSizeUtility.textSize12.sp),
          //                 ),
          //                 SizedBox(
          //                   height: 7.h,
          //                 ),
          //                 Text(
          //                   data.status ?? "",
          //                   style: StyleUtility.soraRegular2F3034TextStyle
          //                       .copyWith(
          //                           color:
          //                               data.status?.toLowerCase() == "approved"
          //                                   ? ColorUtility.color20CA3B
          //                                   : data.status?.toLowerCase() ==
          //                                           "pending"
          //                                       ? ColorUtility.colorFFEE58
          //                                       : ColorUtility.colorFC2E2E,
          //                           fontSize: TextSizeUtility.textSize12.sp),
          //                 ),
          //               ],
          //             ),
          //           ],
          //         ),
          //       ),
          //       Padding(
          //         padding: EdgeInsets.only(right: 8.w, bottom: 8.w, left: 8.w),
          //         child: Row(
          //           mainAxisAlignment: MainAxisAlignment.spaceBetween,
          //           children: [
          //             Column(
          //               crossAxisAlignment: CrossAxisAlignment.start,
          //               children: [
          //                 Text(
          //                   "Requested Time",
          //                   style: StyleUtility.soraRegular999999TextStyle
          //                       .copyWith(
          //                           fontSize: TextSizeUtility.textSize10.sp),
          //                 ),
          //                 SizedBox(
          //                   height: 2.h,
          //                 ),
          //                 Text(
          //                   data.requestedTime ?? "",
          //                   style: StyleUtility.soraRegular2F3034TextStyle
          //                       .copyWith(
          //                           color: ColorUtility.colorFBF8FF,
          //                           fontSize: TextSizeUtility.textSize12.sp),
          //                 ),
          //               ],
          //             ),
          //             Column(
          //               crossAxisAlignment: CrossAxisAlignment.start,
          //               children: [
          //                 Text(
          //                   "Approved Time",
          //                   style: StyleUtility.soraRegular999999TextStyle
          //                       .copyWith(
          //                           fontSize: TextSizeUtility.textSize10.sp),
          //                 ),
          //                 SizedBox(
          //                   height: 2.h,
          //                 ),
          //                 Text(
          //                   data.approvedTime ?? "",
          //                   style: StyleUtility.soraRegular2F3034TextStyle
          //                       .copyWith(
          //                           color: ColorUtility.colorFBF8FF,
          //                           fontSize: TextSizeUtility.textSize12.sp),
          //                 ),
          //               ],
          //             ),
          //             Column(
          //               crossAxisAlignment: CrossAxisAlignment.end,
          //               children: [
          //                 Text(
          //                   "Amount",
          //                   style: StyleUtility.soraRegular999999TextStyle
          //                       .copyWith(
          //                           fontSize: TextSizeUtility.textSize10.sp),
          //                 ),
          //                 SizedBox(
          //                   height: 7.h,
          //                 ),
          //                 Text(
          //                   "${data.usdAmount} MNT",
          //                   style: StyleUtility.soraRegular2F3034TextStyle
          //                       .copyWith(
          //                           color: ColorUtility.colorFBF8FF,
          //                           fontSize: TextSizeUtility.textSize12.sp),
          //                 ),
          //               ],
          //             ),
          //           ],
          //         ),
          //       ),
          //     ],
          //   ),
          // );
        },
      );
    });
  }

  @override
  void dispose() {
    super.dispose();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      controller.resetData();
    });
  }
}
