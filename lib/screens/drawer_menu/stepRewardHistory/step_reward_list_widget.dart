import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/models/step_reawrd_history_model.dart';
import 'package:step_app/screens/drawer_menu/stepRewardHistory/step_reward_history_controller.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/image_utility.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/utilities/text_size_utility.dart';
import 'package:step_app/widgets/no_data_found.dart';

class StepRewardListWidget extends StatelessWidget {
  final StepRewardHistoryController controller;
  const StepRewardListWidget({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Obx(
      () => controller.isLoading.value
          ? circleProgressIndCustom()
          : controller.stepRewardHistoryList.isEmpty
              ? noDataFound()
              : ListView.builder(
                  itemCount: controller.stepRewardHistoryList.length,
                  shrinkWrap: true,
                  itemBuilder: (context, i) {
                    StepRewardHistoryModel stepRewardHistoryModel =
                        controller.stepRewardHistoryList[i];
                    return Container(
                      margin: EdgeInsets.only(top: 15.h),
                      decoration: BoxDecoration(
                          color:
                              ColorUtility.color050505.withValues(alpha: 0.10),
                          border: Border.all(
                              color: ColorUtility.color999999, width: 1.0),
                          borderRadius: BorderRadius.circular(12.0),
                          gradient: LinearGradient(
                              colors: ColorUtility.borderButtonColor)),
                      child: Column(
                        children: [
                          Container(
                            padding: EdgeInsets.symmetric(
                                horizontal: 10.0, vertical: 10.h),
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.only(
                                    topLeft: Radius.circular(12.w),
                                    topRight: Radius.circular(12.w)),
                                color: ColorUtility.color5383D2
                                    .withValues(alpha: 0.20)),
                            // child: Row(
                            //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            //   children: [
                            //     Text(
                            //       "Date",
                            //       style: StyleUtility.soraRegular2F3034TextStyle
                            //           .copyWith(
                            //               color: ColorUtility.color999999,
                            //               fontSize:
                            //                   TextSizeUtility.textSize12.sp),
                            //     ),
                            //     Text(
                            //       stepRewardHistoryModel.datetime,
                            //       style: StyleUtility.soraRegular2F3034TextStyle
                            //           .copyWith(
                            //               color: ColorUtility.colorFBF8FF,
                            //               fontSize:
                            //                   TextSizeUtility.textSize14.sp),
                            //     ),
                            //   ],
                            // ),
                          ),
                          Padding(
                            padding: EdgeInsets.all(10.w),
                            child: Column(
                              children: [
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          "NFT ID",
                                          style: StyleUtility
                                              .soraRegular2F3034TextStyle
                                              .copyWith(
                                                  color:
                                                      ColorUtility.color999999,
                                                  fontSize: TextSizeUtility
                                                      .textSize12.sp),
                                        ),
                                        SizedBox(
                                          height: 7.h,
                                        ),
                                        Text(
                                          stepRewardHistoryModel.uniqueId,
                                          style: StyleUtility
                                              .soraRegular2F3034TextStyle
                                              .copyWith(
                                                  color:
                                                      ColorUtility.colorD0D0D0,
                                                  fontSize: TextSizeUtility
                                                      .textSize14.sp),
                                        ),
                                      ],
                                    ),
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.end,
                                      children: [
                                        Text(
                                          "Date",
                                          style: StyleUtility
                                              .soraRegular2F3034TextStyle
                                              .copyWith(
                                                  color:
                                                      ColorUtility.color999999,
                                                  fontSize: TextSizeUtility
                                                      .textSize12.sp),
                                        ),
                                        SizedBox(
                                          height: 7.h,
                                        ),
                                        Text(
                                          stepRewardHistoryModel.datetime,
                                          style: StyleUtility
                                              .soraRegular2F3034TextStyle
                                              .copyWith(
                                                  color:
                                                      ColorUtility.colorD0D0D0,
                                                  fontSize: TextSizeUtility
                                                      .textSize14.sp),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                                SizedBox(
                                  height: 10.h,
                                ),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          "MNT Reward",
                                          style: StyleUtility
                                              .soraRegular2F3034TextStyle
                                              .copyWith(
                                                  color:
                                                      ColorUtility.color999999,
                                                  fontSize: TextSizeUtility
                                                      .textSize12.sp),
                                        ),
                                        SizedBox(
                                          height: 7.h,
                                        ),
                                        Row(
                                          children: [
                                            // SizedBox(
                                            //   height: 10.h,
                                            //   child: Image.asset(
                                            //       ImageUtility.coinIcon),
                                            // ),
                                            // SizedBox(width: 5.w,),
                                            Text(
                                              // "${stepRewardHistoryModel.amount} MNT",
                                              "${stepRewardHistoryModel.amount} ",
                                              style: StyleUtility
                                                  .soraRegular2F3034TextStyle
                                                  .copyWith(
                                                      color: ColorUtility
                                                          .color20BF55,
                                                      fontSize: TextSizeUtility
                                                          .textSize14.sp),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.end,
                                      children: [
                                        Text(
                                          "Step Count",
                                          style: StyleUtility
                                              .soraRegular2F3034TextStyle
                                              .copyWith(
                                                  color:
                                                      ColorUtility.color999999,
                                                  fontSize: TextSizeUtility
                                                      .textSize12.sp),
                                        ),
                                        SizedBox(
                                          height: 7.h,
                                        ),
                                        Text(
                                          stepRewardHistoryModel.steps
                                              .toString(),
                                          style: StyleUtility
                                              .soraRegular2F3034TextStyle
                                              .copyWith(
                                                  color:
                                                      ColorUtility.colorD0D0D0,
                                                  fontSize: TextSizeUtility
                                                      .textSize14.sp),
                                        ),
                                      ],
                                    )
                                  ],
                                ),
                              ],
                            ),
                          )
                        ],
                      ),
                    );
                  }),
    ));
  }
}
