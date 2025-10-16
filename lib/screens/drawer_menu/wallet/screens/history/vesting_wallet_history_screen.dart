import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/screens/drawer_menu/wallet/controller/vesting_wallet_history_controller.dart';
import 'package:step_app/screens/drawer_menu/wallet/model/vesting_wallet_history_model.dart';
import 'package:step_app/utilities/app_strings.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/common_method.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/utilities/text_size_utility.dart';
import 'package:step_app/widgets/no_data_found.dart';

class VestingWalletHistoryScreen extends StatefulWidget {
  const VestingWalletHistoryScreen({super.key});

  @override
  State<VestingWalletHistoryScreen> createState() =>
      _VestingWalletHistoryScreenState();
}

class _VestingWalletHistoryScreenState
    extends State<VestingWalletHistoryScreen> {
  VestingWalletHistoryController controller = Get.find();

  @override
  void initState() {
    super.initState();
    controller.fetchVestingWalletHistory();
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (controller.isLoading.value &&
          controller.vestingWalletHistoryList.isEmpty) {
        return SizedBox(height: 200, child: circleProgressIndCustom());
      }

      if (!controller.isLoading.value &&
          controller.vestingWalletHistoryList.isEmpty) {
        return noDataFound(topPadding: 20.h);
      }

      return ListView.builder(
        shrinkWrap: true,
        physics: NeverScrollableScrollPhysics(),
        itemCount:
            controller.vestingWalletHistoryList.length +
            (controller.hasMore.value ? 1 : 0),
        itemBuilder: (context, index) {
          if (index == controller.vestingWalletHistoryList.length &&
              controller.vestingWalletHistoryList.isNotEmpty) {
            return SizedBox(height: 200, child: circleProgressIndCustom());
          }

          History history = controller.vestingWalletHistoryList[index];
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
                    borderRadius: BorderRadius.only(
                      topRight: Radius.circular(8.w),
                      topLeft: Radius.circular(8.w),
                    ),
                    color: ColorUtility.color5383D2.withValues(alpha: 0.20),
                  ),
                  child: Row(
                    children: [
                      Text(
                        "Type",
                        style: StyleUtility.soraRegular999999TextStyle.copyWith(
                          fontSize: TextSizeUtility.textSize10.sp,
                        ),
                      ),
                      SizedBox(width: 4.w),
                      Text(
                        history.type ?? "",
                        // data.txnType,
                        style: StyleUtility.soraRegular2F3034TextStyle.copyWith(
                          color: ColorUtility.colorFBF8FF,
                          fontSize: TextSizeUtility.textSize10.sp,
                        ),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: EdgeInsets.all(8.w),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            // "Transferred on",
                            "Date",
                            style: StyleUtility.soraRegular999999TextStyle
                                .copyWith(
                                  fontSize: TextSizeUtility.textSize10.sp,
                                ),
                          ),
                          SizedBox(height: 2.h),
                          Text(
                            history.transferDate ?? "",
                            // data.requestDate,
                            style: StyleUtility.soraRegular2F3034TextStyle
                                .copyWith(
                                  color: ColorUtility.colorFBF8FF,
                                  fontSize: TextSizeUtility.textSize12.sp,
                                ),
                          ),
                        ],
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Text(
                            // "Amount",
                            CommonMethod.deviceTypeIsIos() ? AppStrings.coinName : "Amount",

                            style: StyleUtility.soraRegular999999TextStyle
                                .copyWith(
                                  fontSize: TextSizeUtility.textSize10.sp,
                                ),
                          ),
                          SizedBox(height: 7.h),
                          Text(
                            CommonMethod.deviceTypeIsIos()
                                ? history.amount ?? ""
                                : "${history.amount ?? ""} MNT",
                            style: StyleUtility.soraBoldFFFFFTextStyle.copyWith(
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
                            "Status",
                            style: StyleUtility.soraRegular999999TextStyle
                                .copyWith(
                                  fontSize: TextSizeUtility.textSize12.sp,
                                ),
                          ),
                          SizedBox(height: 7.h),
                          Text(
                            "Success",
                            style: StyleUtility.soraRegular2F3034TextStyle
                                .copyWith(
                                  color: ColorUtility.color20CA3B,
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
