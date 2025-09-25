import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/screens/drawer_menu/wallet/controller/referral_wallet_history_controller.dart';
import 'package:step_app/screens/drawer_menu/wallet/model/step_wallet_history_model.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/common_method.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/utilities/text_size_utility.dart';
import 'package:step_app/widgets/no_data_found.dart';

class ReferralWalletHistoryScreen extends StatefulWidget {
  const ReferralWalletHistoryScreen({super.key});

  @override
  State<ReferralWalletHistoryScreen> createState() =>
      _ReferralWalletHistoryScreenState();
}

class _ReferralWalletHistoryScreenState
    extends State<ReferralWalletHistoryScreen> {
  ReferralWalletHistoryController controller = Get.find();

  @override
  void initState() {
    super.initState();
    controller.fetchWithdrawHistory();
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (controller.isLoading.value && controller.walletHistoryList.isEmpty) {
        return SizedBox(height: 200, child: circleProgressIndCustom());
      }

      if (!controller.isLoading.value && controller.walletHistoryList.isEmpty) {
        return noDataFound(topPadding: 20.h);
      }

      return ListView.builder(
        shrinkWrap: true,
        physics: NeverScrollableScrollPhysics(),
        itemCount:
            controller.walletHistoryList.length +
            (controller.hasMore.value ? 1 : 0),
        itemBuilder: (context, index) {
          if (index == controller.walletHistoryList.length &&
              controller.walletHistoryList.isNotEmpty) {
            return SizedBox(height: 200, child: circleProgressIndCustom());
          }

          History data = controller.walletHistoryList[index];
          return StepReferralWidget(data: data);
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

class StepReferralWidget extends StatelessWidget {
  const StepReferralWidget({super.key, required this.data});

  final History data;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(top: 20.0),
      decoration: BoxDecoration(
        color: ColorUtility.color050505,
        border: Border.all(
          color: ColorUtility.color999999.withValues(alpha: 0.5),
        ),
        borderRadius: BorderRadius.circular(8.0),
      ),
      child: Column(
        children: [
          Container(
            height: 24.h,
            padding: EdgeInsets.symmetric(horizontal: 10.w),
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: ColorUtility.color5383D2.withValues(alpha: 0.20),
              borderRadius: BorderRadius.only(
                topRight: Radius.circular(8.w),
                topLeft: Radius.circular(8.w),
              ),
            ),
            child: Row(
              children: [
                Text(
                  "Type ",
                  style: StyleUtility.soraRegular999999TextStyle.copyWith(
                    fontSize: TextSizeUtility.textSize10.sp,
                  ),
                ),
                SizedBox(width: 7.w),
                Text(
                  data.type ?? "",
                  style: StyleUtility.soraRegular2F3034TextStyle.copyWith(
                    color: ColorUtility.colorFBF8FF,
                    fontSize: TextSizeUtility.textSize10.sp,
                  ),
                ),
              ],
            ),
          ),

          data.type == "Adjustment"
              ? Column(
                  children: [
                    Padding(
                      padding: EdgeInsets.all(8.w),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Adjustment Date",
                                style: StyleUtility.soraRegular999999TextStyle
                                    .copyWith(
                                      fontSize: TextSizeUtility.textSize10.sp,
                                    ),
                              ),
                              SizedBox(height: 2.h),
                              Text(
                                data.requestedDate ?? "",
                                style: StyleUtility.soraRegular2F3034TextStyle
                                    .copyWith(
                                      color: ColorUtility.colorFBF8FF,
                                      fontSize: TextSizeUtility.textSize12.sp,
                                    ),
                              ),
                            ],
                          ),

                          Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text(
                                "Status",
                                style: StyleUtility.soraRegular999999TextStyle
                                    .copyWith(
                                      fontSize: TextSizeUtility.textSize12.sp,
                                    ),
                              ),
                              SizedBox(height: 7.h),
                              Text(
                                data.status ?? "",
                                style: StyleUtility.soraRegular2F3034TextStyle
                                    .copyWith(
                                      color:
                                          data.status?.toLowerCase() ==
                                                  "approved" ||
                                              data.status?.toLowerCase() ==
                                                  "adjusted"
                                          ? ColorUtility.color20CA3B
                                          : data.status?.toLowerCase() ==
                                                "pending"
                                          ? ColorUtility.colorFFEE58
                                          : ColorUtility.colorFC2E2E,
                                      fontSize: TextSizeUtility.textSize12.sp,
                                    ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.only(
                        right: 8.w,
                        bottom: 8.w,
                        left: 8.w,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Adjustment Time",
                                style: StyleUtility.soraRegular999999TextStyle
                                    .copyWith(
                                      fontSize: TextSizeUtility.textSize10.sp,
                                    ),
                              ),
                              SizedBox(height: 2.h),
                              Text(
                                data.requestedTime ?? "",
                                style: StyleUtility.soraRegular2F3034TextStyle
                                    .copyWith(
                                      color: ColorUtility.colorFBF8FF,
                                      fontSize: TextSizeUtility.textSize12.sp,
                                    ),
                              ),
                            ],
                          ),

                          Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text(
                                CommonMethod.deviceTypeIsIos()
                                    ? "MNT"
                                    : "Amount",
                                style: StyleUtility.soraRegular999999TextStyle
                                    .copyWith(
                                      fontSize: TextSizeUtility.textSize10.sp,
                                    ),
                              ),
                              SizedBox(height: 7.h),
                              Text(
                                CommonMethod.deviceTypeIsIos()
                                    ? "${data.usdAmount} "
                                    : "${data.usdAmount} MNT",
                                style: StyleUtility.soraRegular2F3034TextStyle
                                    .copyWith(
                                      color:
                                          data.status?.toLowerCase() ==
                                              "approved"
                                          ? ColorUtility.color20CA3B
                                          : data.status?.toLowerCase() ==
                                                "pending"
                                          ? ColorUtility.colorFFEE58
                                          : ColorUtility.colorFC2E2E,
                                      //ColorUtility.colorFBF8FF,
                                      fontSize: TextSizeUtility.textSize12.sp,
                                    ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                )
              : Column(
                  children: [
                    Padding(
                      padding: EdgeInsets.all(8.w),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Requested Date",
                                style: StyleUtility.soraRegular999999TextStyle
                                    .copyWith(
                                      fontSize: TextSizeUtility.textSize10.sp,
                                    ),
                              ),
                              SizedBox(height: 2.h),
                              Text(
                                data.requestedDate ?? "",
                                style: StyleUtility.soraRegular2F3034TextStyle
                                    .copyWith(
                                      color: ColorUtility.colorFBF8FF,
                                      fontSize: TextSizeUtility.textSize12.sp,
                                    ),
                              ),
                            ],
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                data.status?.toLowerCase() == 'rejected'
                                    ? "Rejected Date"
                                    : "Approved Date",
                                style: StyleUtility.soraRegular999999TextStyle
                                    .copyWith(
                                      fontSize: TextSizeUtility.textSize10.sp,
                                    ),
                              ),
                              SizedBox(height: 7.h),
                              Text(
                                // data.status?.toLowerCase() == 'rejected' ||
                                data.status?.toLowerCase() == 'pending'
                                    ? "NA"
                                    : data.approvedDate ?? "",
                                style: StyleUtility.soraRegular2F3034TextStyle
                                    .copyWith(
                                      color: ColorUtility.colorFBF8FF,
                                      fontSize: TextSizeUtility.textSize12.sp,
                                    ),
                              ),
                            ],
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text(
                                "Status",
                                style: StyleUtility.soraRegular999999TextStyle
                                    .copyWith(
                                      fontSize: TextSizeUtility.textSize12.sp,
                                    ),
                              ),
                              SizedBox(height: 7.h),
                              Text(
                                data.status ?? "",
                                style: StyleUtility.soraRegular2F3034TextStyle
                                    .copyWith(
                                      color:
                                          data.status?.toLowerCase() ==
                                              "approved"
                                          ? ColorUtility.color20CA3B
                                          : data.status?.toLowerCase() ==
                                                "pending"
                                          ? ColorUtility.colorFFEE58
                                          : ColorUtility.colorFC2E2E,
                                      fontSize: TextSizeUtility.textSize12.sp,
                                    ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.only(
                        right: 8.w,
                        bottom: 8.w,
                        left: 8.w,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Requested Time",
                                style: StyleUtility.soraRegular999999TextStyle
                                    .copyWith(
                                      fontSize: TextSizeUtility.textSize10.sp,
                                    ),
                              ),
                              SizedBox(height: 2.h),
                              Text(
                                data.requestedTime ?? "",
                                style: StyleUtility.soraRegular2F3034TextStyle
                                    .copyWith(
                                      color: ColorUtility.colorFBF8FF,
                                      fontSize: TextSizeUtility.textSize12.sp,
                                    ),
                              ),
                            ],
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                data.status?.toLowerCase() == 'rejected'
                                    ? "Rejected Time"
                                    : "Approved Time",
                                style: StyleUtility.soraRegular999999TextStyle
                                    .copyWith(
                                      fontSize: TextSizeUtility.textSize10.sp,
                                    ),
                              ),
                              SizedBox(height: 2.h),
                              Text(
                                data.approvedTime ?? "",
                                style: StyleUtility.soraRegular2F3034TextStyle
                                    .copyWith(
                                      color: ColorUtility.colorFBF8FF,
                                      fontSize: TextSizeUtility.textSize12.sp,
                                    ),
                              ),
                            ],
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text(
                                CommonMethod.deviceTypeIsIos()
                                    ? "MNT"
                                    : "Amount",
                                style: StyleUtility.soraRegular999999TextStyle
                                    .copyWith(
                                      fontSize: TextSizeUtility.textSize10.sp,
                                    ),
                              ),
                              SizedBox(height: 7.h),
                              Text(
                                // "${data.usdAmount} ",
                                CommonMethod.deviceTypeIsIos()
                                    ? "${data.usdAmount} "
                                    : "${data.usdAmount} MNT",
                                style: StyleUtility.soraRegular2F3034TextStyle
                                    .copyWith(
                                      color:
                                          data.status?.toLowerCase() ==
                                              "approved"
                                          ? ColorUtility.color20CA3B
                                          : data.status?.toLowerCase() ==
                                                "pending"
                                          ? ColorUtility.colorFFEE58
                                          : ColorUtility.colorFC2E2E,
                                      //ColorUtility.colorFBF8FF,
                                      fontSize: TextSizeUtility.textSize12.sp,
                                    ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
        ],
      ),
    );
  }
}
