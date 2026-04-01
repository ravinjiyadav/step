import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/logger/app_logger.dart';
import 'package:step_app/screens/drawer_menu/wallet/vesting_transfer_amount/vesting_transfer_amount_controller.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/common_method.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/utilities/text_size_utility.dart';
import 'package:step_app/widgets/appbars/common_appbar.dart';
import 'package:step_app/widgets/no_data_found.dart';

class VestingAmountTransferScreen extends StatefulWidget {
  const VestingAmountTransferScreen({super.key});

  @override
  State<VestingAmountTransferScreen> createState() =>
      _VestingAmountTransferScreenState();
}

class _VestingAmountTransferScreenState
    extends State<VestingAmountTransferScreen> {
  VestingTransferAmountController controller = Get.find();

  @override
  void initState() {
    super.initState();
    controller.fetchVestingWalletReleaseHistory();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: appbarOnlyTitleCenter(
        "Vesting Wallet Details",
        centerTitle: false,
        isBackBtnShow: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child:


        Obx(() =>


        controller.isLoading.value == true ?

        circleProgressIndCustom() :

            Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            Text(
              "Total Vested : ${controller.walletSummary.value.totalVested}",
              style: StyleUtility
                  .soraRegular2F3034TextStyle
                  .copyWith(
                color: ColorUtility.colorFBF8FF,
                fontSize:
                TextSizeUtility.textSize14.sp,
              ),
            ),

            SizedBox(
              height: 5.h,
            ),
            Text(
              "Total Staked : ${controller.walletSummary.value.totalStaked}",
              style: StyleUtility
                  .soraRegular2F3034TextStyle
                  .copyWith(
                color: ColorUtility.colorFBF8FF,
                fontSize:
                TextSizeUtility.textSize14.sp,
              ),
            ),

            SizedBox(
              height: 5.h,
            ),

            Text(
              "Total Released : ${controller.walletSummary.value.totalReleased}",
              style: StyleUtility
                  .soraRegular2F3034TextStyle
                  .copyWith(
                color: ColorUtility.colorFBF8FF,
                fontSize:
                TextSizeUtility.textSize14.sp,
              ),
            ),


            Expanded(
              child: Obx(() {
                if (controller.isLoading.value &&
                    controller.vestingWalletHistoryList.isEmpty) {
                  return circleProgressIndCustom();
                }

                if (!controller.isLoading.value &&
                    controller.vestingWalletHistoryList.isEmpty) {
                  return noDataFound(topPadding: 20.h);
                }

                return NotificationListener<ScrollNotification>(
                  onNotification: (ScrollNotification scrollInfo) {
                    if (scrollInfo.metrics.pixels ==
                        scrollInfo.metrics.maxScrollExtent &&
                        !controller.isLoading.value) {
                      AppLogger.logD("Fetch Next");
                      controller.fetchVestingWalletReleaseHistory();
                    }
                    return false;
                  },
                  child: ListView.builder(
                    itemCount:
                    controller.vestingWalletHistoryList.length +
                        (controller.hasMore.value ? 1 : 0),
                    itemBuilder: (context, index) {
                      if (index == controller.vestingWalletHistoryList.length &&
                          controller.vestingWalletHistoryList.isNotEmpty) {
                        return SizedBox(
                          height: 200,
                          child: circleProgressIndCustom(),
                        );
                      }

                      var data = controller.vestingWalletHistoryList[index];
                      return Container(
                        margin: EdgeInsets.only(top: 20.0),
                        decoration: BoxDecoration(
                          color: ColorUtility.color050505,
                          border: Border.all(
                            color: ColorUtility.color999999.withValues(
                              alpha: 0.5,
                            ),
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
                                color: ColorUtility.color5383D2.withValues(
                                  alpha: 0.20,
                                ),

                                borderRadius: BorderRadius.only(
                                  topRight: Radius.circular(8.w),
                                  topLeft: Radius.circular(8.w),
                                ),
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.all(8.w),
                              child: Row(
                                mainAxisAlignment:
                                MainAxisAlignment.spaceBetween,
                                children: [
                                  Column(
                                    crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        CommonMethod.deviceTypeIsIos()
                                            ? data.currencyName ?? " "
                                            : "Amount",
                                        style: StyleUtility
                                            .soraRegular999999TextStyle
                                            .copyWith(
                                          fontSize:
                                          TextSizeUtility.textSize10.sp,
                                        ),
                                      ),
                                      SizedBox(height: 7.h),
                                      Text(
                                        CommonMethod.deviceTypeIsIos()
                                            ? "${data.amount ?? 0}"
                                            : "${data.amount ?? 0} ${data.currencyName}",
                                        style: StyleUtility
                                            .soraRegular999999TextStyle
                                            .copyWith(
                                          color: ColorUtility.colorFBF8FF,
                                          fontSize:
                                          TextSizeUtility.textSize12.sp,
                                        ),
                                      ),
                                    ],
                                  ),
                                  Column(
                                    crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        "Released Date",
                                        style: StyleUtility
                                            .soraRegular999999TextStyle
                                            .copyWith(
                                          fontSize:
                                          TextSizeUtility.textSize10.sp,
                                        ),
                                      ),
                                      SizedBox(height: 2.h),
                                      Text(
                                        data.releaseDate ?? "",
                                        style: StyleUtility
                                            .soraRegular2F3034TextStyle
                                            .copyWith(
                                          color: ColorUtility.colorFBF8FF,
                                          fontSize:
                                          TextSizeUtility.textSize12.sp,
                                        ),
                                      ),
                                    ],
                                  ),
                                  Column(
                                    crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        "Status",
                                        style: StyleUtility
                                            .soraRegular999999TextStyle
                                            .copyWith(
                                          fontSize:
                                          TextSizeUtility.textSize12.sp,
                                        ),
                                      ),
                                      SizedBox(height: 7.h),
                                      Text(
                                        data.status ?? "",
                                        style: StyleUtility
                                            .soraRegular2F3034TextStyle
                                            .copyWith(
                                          color: ColorUtility.colorFBF8FF,
                                          fontSize:
                                          TextSizeUtility.textSize12.sp,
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
                );
              }),
            ),
          ],
        ),),
      ),




    );
  }
}
