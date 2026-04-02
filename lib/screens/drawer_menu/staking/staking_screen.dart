import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/screens/drawer_menu/staking/staking_controller.dart';
import 'package:step_app/screens/drawer_menu/staking/widgets/stake_view.dart';
import 'package:step_app/utilities/app_strings.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/common_method.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/enum.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/utilities/text_size_utility.dart';
import 'package:step_app/widgets/appbars/common_appbar.dart';
import 'package:step_app/widgets/buttons/custom_button.dart';
import 'package:step_app/widgets/no_data_found.dart';

class StakingScreen extends StatefulWidget {
  const StakingScreen({super.key});

  @override
  State<StakingScreen> createState() => _StakingScreenState();
}

class _StakingScreenState extends State<StakingScreen> {
  final StakingController controller = Get.find();

  @override
  void initState() {
    super.initState();
    controller.getStakingListApi();
    controller.fetchStakingHistory();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: appbarOnlyTitleCenter(
        "Staking History",
        centerTitle: false,
        isBackBtnShow: true,
      ),
      body: SafeArea(
        child: Obx(
          () => controller.isLoading.value
              ? circleProgressIndCustom()
              : SingleChildScrollView(
                  controller: controller.scrollController,
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      children: [
                      //  StakeView(controller: controller),
                      //  SizedBox(height: 30.h),
                        Obx(() {
                          if (controller.isLoadingHistory.value &&
                              controller.historyList.isEmpty) {
                            return SizedBox(
                              height: 200,
                              child: circleProgressIndCustom(),
                            );
                          }
                          if (!controller.isLoadingHistory.value &&
                              controller.historyList.isEmpty) {
                            return SizedBox();
                          }
                          return NotificationListener<ScrollNotification>(
                            onNotification:
                                (ScrollNotification scrollNotification) {
                                  if (scrollNotification.metrics.pixels ==
                                          scrollNotification
                                              .metrics
                                              .maxScrollExtent &&
                                      !controller.isLoadingHistory.value) {
                                    controller.fetchStakingHistory();
                                  }
                                  return false;
                                },
                            child: Column(
                              children: [
                                // Container(
                                //   width: getWidth(),
                                //   padding: EdgeInsets.all(8.sp),
                                //   decoration: BoxDecoration(
                                //     border: Border(
                                //       bottom: BorderSide(
                                //         color: ColorUtility.color999999
                                //             .withValues(alpha: 0.25),
                                //         width: 1.0,
                                //       ),
                                //       top: BorderSide(
                                //         color: ColorUtility.color999999
                                //             .withValues(alpha: 0.25),
                                //         width: 1.0,
                                //       ),
                                //     ),
                                //   ),
                                //   child: Text(
                                //     "Staking History",
                                //     textAlign: TextAlign.center,
                                //     style: StyleUtility.ts16white400SoroFBF8FF,
                                //   ),
                                // ),
                                ListView.builder(
                                  shrinkWrap: true,
                                  itemCount:
                                      controller.historyList.length +
                                      (controller.hasMore.value ? 1 : 0),
                                  physics: NeverScrollableScrollPhysics(),
                                  itemBuilder: (context, index) {
                                    if (index ==
                                            controller.historyList.length &&
                                        controller.historyList.isNotEmpty) {
                                      return SizedBox(
                                        height: 200,
                                        child: circleProgressIndCustom(),
                                      );
                                    }
                                    var data = controller.historyList[index];
                                    return Container(
                                      margin: EdgeInsets.only(bottom: 20.0),
                                      decoration: BoxDecoration(
                                        color: ColorUtility.color050505
                                            .withValues(alpha: 0.10),
                                        border: Border.all(
                                          color: ColorUtility.color999999,
                                          width: 0.5,
                                        ),
                                        borderRadius: BorderRadius.circular(
                                          12.0,
                                        ),
                                      ),
                                      child: Column(
                                        children: [
                                          Container(
                                            height: 24.h,
                                            padding: EdgeInsets.symmetric(
                                              horizontal: 8.w,
                                            ),
                                            alignment: Alignment.center,
                                            decoration: BoxDecoration(
                                              color: ColorUtility.color5383D2
                                                  .withValues(alpha: 0.20),
                                              borderRadius: BorderRadius.only(
                                                topRight: Radius.circular(12.w),
                                                topLeft: Radius.circular(12.w),
                                              ),
                                            ),
                                            child: Row(
                                              children: [
                                                Text(
                                                  "Type",
                                                  style: StyleUtility
                                                      .soraRegular999999TextStyle
                                                      .copyWith(
                                                        fontSize:
                                                            TextSizeUtility
                                                                .textSize10
                                                                .sp,
                                                      ),
                                                ),
                                                SizedBox(width: 7.w),
                                                Text(
                                                  "Stake",
                                                  style: StyleUtility
                                                      .soraRegular2F3034TextStyle
                                                      .copyWith(
                                                        color: ColorUtility
                                                            .colorFBF8FF,
                                                        fontSize:
                                                            TextSizeUtility
                                                                .textSize12
                                                                .sp,
                                                      ),
                                                ),
                                              ],
                                            ),
                                          ),
                                          Padding(
                                            padding: EdgeInsets.all(8.w),
                                            child: Column(
                                              children: [
                                                Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  children: [
                                                    Column(
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .start,
                                                      children: [
                                                        Text(
                                                          "Date",
                                                          style: StyleUtility
                                                              .soraRegular999999TextStyle
                                                              .copyWith(
                                                                fontSize:
                                                                    TextSizeUtility
                                                                        .textSize10
                                                                        .sp,
                                                              ),
                                                        ),
                                                        SizedBox(height: 7.h),
                                                        Text(
                                                          data.date ?? "",
                                                          style: StyleUtility
                                                              .soraRegular2F3034TextStyle
                                                              .copyWith(
                                                                color: ColorUtility
                                                                    .colorFBF8FF,
                                                                fontSize:
                                                                    TextSizeUtility
                                                                        .textSize12
                                                                        .sp,
                                                              ),
                                                        ),
                                                      ],
                                                    ),
                                                    SizedBox(width: 5.w),
                                                    Expanded(
                                                      child: Column(
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .center,
                                                        children: [
                                                          Text(
                                                            CommonMethod.deviceTypeIsIos()
                                                                ? "Released ${data.releaseAmountCoinName ?? ""}"
                                                                : "Released Amount",
                                                            style: StyleUtility
                                                                .soraRegular999999TextStyle
                                                                .copyWith(
                                                                  fontSize:
                                                                      TextSizeUtility
                                                                          .textSize10
                                                                          .sp,
                                                                ),
                                                          ),
                                                          SizedBox(height: 7.h),
                                                          Text(
                                                            // "${data.amount ?? 0} MNT",
                                                            "${data.releaseAmount ?? ""} ${data.releaseAmountCoinName ?? ""}",
                                                            style: StyleUtility
                                                                .soraRegular999999TextStyle
                                                                .copyWith(
                                                                  color: ColorUtility
                                                                      .colorFBF8FF,
                                                                  fontSize:
                                                                      TextSizeUtility
                                                                          .textSize12
                                                                          .sp,
                                                                ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                    SizedBox(width: 5.w),
                                                    Column(
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .start,
                                                      children: [
                                                        Text(
                                                          "Stake Plan",
                                                          style: StyleUtility
                                                              .soraRegular999999TextStyle
                                                              .copyWith(
                                                                fontSize:
                                                                    TextSizeUtility
                                                                        .textSize12
                                                                        .sp,
                                                              ),
                                                        ),
                                                        SizedBox(height: 7.h),
                                                        Text(
                                                          "${data.durationMonth ?? ""} Months",
                                                          style: StyleUtility
                                                              .soraRegular2F3034TextStyle
                                                              .copyWith(
                                                                color: ColorUtility
                                                                    .colorFBF8FF,
                                                                fontSize:
                                                                    TextSizeUtility
                                                                        .textSize12
                                                                        .sp,
                                                              ),
                                                        ),
                                                      ],
                                                    ),
                                                  ],
                                                ),
                                                SizedBox(height: 12.h),
                                                Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  children: [
                                                    Column(
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .start,
                                                      children: [
                                                        Text(
                                                          "Released Date",
                                                          style: StyleUtility
                                                              .soraRegular999999TextStyle
                                                              .copyWith(
                                                                fontSize:
                                                                    TextSizeUtility
                                                                        .textSize10
                                                                        .sp,
                                                              ),
                                                        ),
                                                        SizedBox(height: 7.h),
                                                        Text(
                                                          "${data.releaseDate ?? ""} ",
                                                          style: StyleUtility
                                                              .soraRegular2F3034TextStyle
                                                              .copyWith(
                                                                color: ColorUtility
                                                                    .colorFBF8FF,
                                                                fontSize:
                                                                    TextSizeUtility
                                                                        .textSize12
                                                                        .sp,
                                                              ),
                                                        ),
                                                      ],
                                                    ),
                                                    SizedBox(width: 5.w),
                                                    Column(
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .start,
                                                      children: [
                                                        Text(
                                                          CommonMethod.deviceTypeIsIos()
                                                              ? "Stake ${data.stakeAmountCoinName ?? ""}"
                                                              : "Stake Amount",
                                                          style: StyleUtility
                                                              .soraRegular999999TextStyle
                                                              .copyWith(
                                                                fontSize:
                                                                    TextSizeUtility
                                                                        .textSize10
                                                                        .sp,
                                                              ),
                                                        ),
                                                        SizedBox(height: 7.h),
                                                        Text(
                                                          "${data.stakeAmount ?? ""} ${data.stakeAmountCoinName ?? ""}",
                                                          style: StyleUtility
                                                              .soraRegular999999TextStyle
                                                              .copyWith(
                                                                color: ColorUtility
                                                                    .colorFBF8FF,
                                                                fontSize:
                                                                    TextSizeUtility
                                                                        .textSize12
                                                                        .sp,
                                                              ),
                                                        ),
                                                      ],
                                                    ),
                                                    CustomButton(
                                                      fontsize: TextSizeUtility
                                                          .textSize14
                                                          .sp,
                                                      // buttonText:
                                                      //     CommonMethod.deviceTypeIsIos()
                                                      //     ? "Collect"
                                                      //     : "Claim",
                                                      // buttonType:
                                                      //     data.claim == 0
                                                      //     ? ButtonType
                                                      //           .disableType
                                                      //     : null,

                                                      buttonText:
                                                      data.claim == 1
                                                          ? "Claimed"
                                                          : "Claim",

                                                      buttonType:
                                                      //  data.claim == 0 ||  data.isEnable == true
                                                      data.isEnable ==
                                                          false ||
                                                          data.claim == 1
                                                          ? ButtonType
                                                          .disableType
                                                          : null,

                                                      width: 100.w,
                                                      height: 35.h,
                                                      // onTap: data.claim == 0
                                                      //     ? null
                                                      //     : () {},

                                                      onTap:
                                                      data.isEnable ==
                                                          false ||
                                                          data.claim == 1
                                                          ? null
                                                          : () {
                                                        controller
                                                            .claimStackApi(
                                                          data,
                                                        );
                                                      },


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
                            ),
                          );
                        }),
                      ],
                    ),
                  ),
                ),
        ),
      ),
    );
  }
}
