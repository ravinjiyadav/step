import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/utilities/text_size_utility.dart';
import 'package:step_app/widgets/appbars/common_appbar.dart';
import 'package:step_app/widgets/no_data_found.dart';
import 'credit_history_controller.dart';

class CreditHistoryScreen extends StatefulWidget {
  const CreditHistoryScreen({super.key});

  @override
  State<CreditHistoryScreen> createState() => _CreditHistoryScreenState();
}

class _CreditHistoryScreenState extends State<CreditHistoryScreen> {
  final CreditHistoryController controller = Get.find();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: appbarOnlyTitleCenter(
        "Credit History",
        isBackBtnShow: true,
        centerTitle: false,
      ),
      body: Obx(() {
        if (controller.isLoading.value &&
            controller.creditRewardHistory.isEmpty) {
          return circleProgressIndCustom();
        }

        if (!controller.isLoading.value &&
            controller.creditRewardHistory.isEmpty) {
          return noDataFound(topPadding: 20.h);
        }

        return NotificationListener<ScrollNotification>(
          onNotification: (ScrollNotification scrollInfo) {
            if (scrollInfo.metrics.pixels ==
                    scrollInfo.metrics.maxScrollExtent &&
                !controller.isLoading.value) {
              controller.creditHistoryApi();
            }
            return false;
          },
          child: ListView.builder(
            itemCount:
                controller.creditRewardHistory.length +
                (controller.hasMore.value ? 1 : 0),
            itemBuilder: (context, index) {
              if (index == controller.creditRewardHistory.length &&
                  controller.creditRewardHistory.isNotEmpty) {
                return SizedBox(height: 200, child: circleProgressIndCustom());
              }
              var creditHistory = controller.creditRewardHistory[index];
              return Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: Container(
                  margin: EdgeInsets.only(top: 15.h),
                
                  decoration: BoxDecoration(
                    color: ColorUtility.color050505.withValues(alpha: 0.10),
                    border: Border.all(
                      color: ColorUtility.color999999,
                      width: 1.0,
                    ),
                    borderRadius: BorderRadius.circular(12.0),
                  ),
                  child: Column(
                    children: [
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 10.0,
                          vertical: 10.h,
                        ),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(12.w),
                            topRight: Radius.circular(12.w),
                          ),
                          color: ColorUtility.color5383D2.withValues(alpha: 0.20),
                        ),
                        child: Row(
                          children: [
                            Text(
                              "Type",
                              style: StyleUtility.soraRegularFBF8FFTextStyle
                                  .copyWith(fontSize: 10.sp),
                            ),
                            SizedBox(width: 7.w),
                            Text(
                              creditHistory.rewardDate ?? "",
                              style: StyleUtility.soraRegularFBF8FFTextStyle
                                  .copyWith(fontSize: 10.sp),
                            ),
                          ],
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.all(10.w),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      "Date",
                                      style: StyleUtility
                                          .soraRegular999999TextStyle
                                          .copyWith(
                                            fontSize:
                                                TextSizeUtility.textSize12.sp,
                                          ),
                                    ),
                                    SizedBox(height: 2.h),
                                    Text(
                                      creditHistory.reward ?? "",
                                      style: StyleUtility
                                          .soraSemiBoldD0D0D0TextStyle
                                          .copyWith(
                                            fontSize:
                                                TextSizeUtility.textSize12.sp,
                                          ),
                                    ),
                                  ],
                                ),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: [
                                    Text(
                                      "Time",
                                      style: StyleUtility
                                          .soraRegular999999TextStyle
                                          .copyWith(
                                            fontSize:
                                                TextSizeUtility.textSize12.sp,
                                          ),
                                    ),
                                    SizedBox(height: 2.h),
                                    Text(
                                      "11:30 AM",
                
                                      style: StyleUtility
                                          .soraSemiBoldD0D0D0TextStyle
                                          .copyWith(
                                            fontSize:
                                                TextSizeUtility.textSize12.sp,
                                          ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            SizedBox(height: 10.h),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                // creditHistory.value != null
                                //     ?
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      "Credit Used",
                                      style: StyleUtility
                                          .soraRegular999999TextStyle
                                          .copyWith(
                                            fontSize:
                                                TextSizeUtility.textSize12.sp,
                                          ),
                                    ),
                                    SizedBox(height: 2.h),
                                    Text(
                                      creditHistory.steps ?? "",
                                      style: StyleUtility
                                          .soraSemiBoldD0D0D0TextStyle
                                          .copyWith(
                                            color: ColorUtility.colorD0D0D0,
                                            fontSize:
                                                TextSizeUtility.textSize12.sp,
                                          ),
                                    ),
                                  ],
                                ),
                                // : Column(
                                //     crossAxisAlignment:
                                //         CrossAxisAlignment.start,
                                //     children: [
                                //       Text(
                                //         "Wallet Address",
                                //         style: StyleUtility
                                //             .soraRegular999999TextStyle
                                //             .copyWith(
                                //               fontSize: TextSizeUtility
                                //                   .textSize12
                                //                   .sp,
                                //             ),
                                //       ),
                                //       SizedBox(height: 7.h),
                                //       getAddreeLast4digitWidget(
                                //         "23ab...f67d",
                                //         gradienText: false,
                                //       ),
                                //     ],
                                //   ),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: [
                                    Text(
                                      "Amount",
                                      style: StyleUtility
                                          .soraRegular999999TextStyle
                                          .copyWith(
                                            fontSize:
                                                TextSizeUtility.textSize12.sp,
                                          ),
                                    ),
                                    SizedBox(height: 2.h),
                                    Text(
                                      creditHistory.steps ?? "",
                                      style: StyleUtility
                                          .soraSemiBoldD0D0D0TextStyle
                                          .copyWith(
                                            color:
                                                // amount == deduct ? ColorUtility.colorFF3B30 :
                                                ColorUtility.color20BF55,
                                            fontSize:
                                                TextSizeUtility.textSize12.sp,
                                          ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        );
      }),
    );
  }
}
