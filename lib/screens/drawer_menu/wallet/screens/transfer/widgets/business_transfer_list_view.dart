import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:step_app/screens/drawer_menu/wallet/screens/transfer/transfer_controller.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/common_method.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/utilities/text_size_utility.dart';
import 'package:step_app/widgets/no_data_found.dart';
import '../model/business_wallet_transfer_history_model.dart';

class BusinessTransferListView extends StatelessWidget {
  final TransferController controller;

  const BusinessTransferListView({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (controller.isLoadingHistory.value &&
          controller.walletHistoryList.isEmpty) {
        return SizedBox(height: 200, child: circleProgressIndCustom());
      }

      if (!controller.isLoadingHistory.value &&
          controller.walletHistoryList.isEmpty) {
        return SizedBox();
      }

      return Column(
        children: [
          Container(
            width: getWidth(),
            padding: EdgeInsets.all(8.sp),
            decoration: BoxDecoration(
              border: Border(
                bottom: BorderSide(
                  color: ColorUtility.color999999.withValues(alpha: 0.25),
                  width: 1.0,
                ),
                top: BorderSide(
                  color: ColorUtility.color999999.withValues(alpha: 0.25),
                  width: 1.0,
                ),
              ),
            ),
            child: Text(
              "Transfer History",
              textAlign: TextAlign.center,
              style: StyleUtility.ts16white400SoroFBF8FF,
            ),
          ),
          ListView.builder(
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
                            style: StyleUtility.soraRegular999999TextStyle
                                .copyWith(
                                  fontSize: TextSizeUtility.textSize10.sp,
                                ),
                          ),
                          SizedBox(width: 7.w),
                          Text(
                            "Transfer",
                            style: StyleUtility.soraRegular2F3034TextStyle
                                .copyWith(
                                  color: ColorUtility.colorFBF8FF,
                                  fontSize: TextSizeUtility.textSize10.sp,
                                ),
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
                                "Transfer Date",
                                style: StyleUtility.soraRegular999999TextStyle
                                    .copyWith(
                                      fontSize: TextSizeUtility.textSize10.sp,
                                    ),
                              ),
                              SizedBox(height: 2.h),
                              Text(
                                data.transferDate ?? "",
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
                                    ? "${data.transferAmount}"
                                    : "${data.transferAmount} MNT",
                                style: StyleUtility.soraRegular2F3034TextStyle
                                    .copyWith(
                                      color: ColorUtility.colorFBF8FF,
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
              );
            },
          ),
        ],
      );
    });
  }
}
