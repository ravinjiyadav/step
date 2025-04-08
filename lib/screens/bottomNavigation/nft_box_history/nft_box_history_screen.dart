import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:step_app/logger/app_logger.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/widgets/appbars/common_appbar.dart';
import 'package:step_app/widgets/no_data_found.dart';

import 'nft_box_history_controller.dart';

class NftBoxHistoryScreen extends StatefulWidget {
  NftBoxHistoryScreen({super.key});

  @override
  State<NftBoxHistoryScreen> createState() => _NftBoxHistoryScreenState();
}

class _NftBoxHistoryScreenState extends State<NftBoxHistoryScreen> {
  NftBoxHistoryController controller = Get.find();

  @override
  Widget build(BuildContext context) {
    controller.isLoading;
    return Scaffold(
      backgroundColor: ColorUtility.color0E0E0F,
      appBar: appbarOnlyTitleCenter("Subscription History",
          centerTitle: false, isBackBtnShow: true),
      body: SafeArea(
        child: Padding(
            padding: EdgeInsets.all(16.w),
            child: Obx(() {
              if (controller.isLoading.value && controller.boxHistory.isEmpty) {
                return circleProgressIndCustom();
              }

              if (!controller.isLoading.value &&
                  controller.boxHistory.isEmpty) {
                return noDataFound(topPadding: 20.h);
              }

              return NotificationListener<ScrollNotification>(
                onNotification: (ScrollNotification scrollInfo) {
                  if (scrollInfo.metrics.pixels ==
                          scrollInfo.metrics.maxScrollExtent &&
                      !controller.isLoading.value) {
                    controller.boxInvestmentHistory();
                  }
                  return false;
                },
                child: ListView.builder(
                  itemCount: controller.boxHistory.length +
                      (controller.hasMore.value ? 1 : 0),
                  itemBuilder: (context, index) {
                    if (index == controller.boxHistory.length &&
                        controller.boxHistory.isNotEmpty) {
                      return SizedBox(
                          height: 200, child: circleProgressIndCustom());
                    }

                    var history = controller.boxHistory[index];
                    return Column(
                      children: [
                        Container(
                          decoration: BoxDecoration(
                              color: ColorUtility.color050505,
                              borderRadius: BorderRadius.circular(12.sp),
                              border: Border.all(
                                  width: 0.5, color: ColorUtility.color999999)),
                          child: Column(
                            children: [
                              Container(
                                padding: EdgeInsets.all(8.w),
                                width: getWidth(),
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.only(
                                        topLeft: Radius.circular(12.sp),
                                        topRight: Radius.circular(12.sp)),
                                    color: ColorUtility.color5383D2
                                        .withValues(alpha: 0.20)),
                                child: Text(
                                  'Transaction Successful',
                                  style: StyleUtility.soraRegularFBF8FFTextStyle
                                      .copyWith(fontSize: 10.sp),
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Column(
                                      children: [
                                        Text(
                                          "Subscription Date",
                                          style: StyleUtility
                                              .soraRegular999999TextStyle
                                              .copyWith(fontSize: 10.sp),
                                        ),
                                        SizedBox(
                                          height: 7.h,
                                        ),
                                        Text(
                                          history.investmentDate ?? "",
                                          style: StyleUtility
                                              .soraRegular999999TextStyle
                                              .copyWith(
                                                  fontSize: 12.sp,
                                                  color:
                                                      ColorUtility.colorD0D0D0),
                                        ),
                                      ],
                                    ),
                                    SizedBox(
                                      width: 10.w,
                                    ),
                                    Column(
                                      children: [
                                        Text(
                                          "Valid Till",
                                          style: StyleUtility
                                              .soraRegular999999TextStyle
                                              .copyWith(fontSize: 10.sp),
                                        ),
                                        SizedBox(
                                          height: 7.h,
                                        ),
                                        Text(
                                          history.expiryDate ?? "",
                                          style: StyleUtility
                                              .soraRegular999999TextStyle
                                              .copyWith(
                                                  fontSize: 12.sp,
                                                  color:
                                                      ColorUtility.colorF44336),
                                        ),
                                      ],
                                    ),
                                    SizedBox(
                                      width: 10.w,
                                    ),
                                    Expanded(
                                      child: Column(
                                        children: [
                                          Text(
                                            "Amount",
                                            style: StyleUtility
                                                .soraRegular999999TextStyle
                                                .copyWith(fontSize: 10.sp),
                                          ),
                                          SizedBox(
                                            height: 7.h,
                                          ),
                                          Text(
                                            history.amountUsd ?? "",
                                            style: StyleUtility
                                                .soraBoldFBF8FFTextStyle
                                                .copyWith(
                                                    fontSize: 12.sp,
                                                    color: ColorUtility
                                                        .color20BF55),
                                          ),
                                        ],
                                      ),
                                    ),
                                    SizedBox(
                                      width: 5.w,
                                    ),
                                    Expanded(
                                      child: Column(
                                        children: [
                                          Text(
                                            "MNT",
                                            style: StyleUtility
                                                .soraRegular999999TextStyle
                                                .copyWith(fontSize: 10.sp),
                                          ),
                                          SizedBox(
                                            height: 7.h,
                                          ),
                                          Text(
                                            history.amountMnt ?? "",
                                            style: StyleUtility
                                                .soraBoldFBF8FFTextStyle
                                                .copyWith(
                                                    fontSize: 12.sp,
                                                    color: ColorUtility
                                                        .color56E3FF),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              )
                            ],
                          ),
                        ),
                        SizedBox(
                          height: 15.sp,
                        )
                      ],
                    );
                  },
                ),
              );
            })),
      ),
    );
  }
}
