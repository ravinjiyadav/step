import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:step_app/models/reward_level_model.dart';
import 'package:step_app/routes/app_routes.dart';
import 'package:step_app/screens/drawer_menu/reward%20level/reward_level_controller.dart';
import 'package:step_app/utilities/app_strings.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/utilities/text_size_utility.dart';
import 'package:step_app/widgets/buttons/custom_button.dart';
import 'package:step_app/widgets/no_data_found.dart';

Widget rewardLevelListview(RewardlevelController controller) {
  return Obx(() => controller.isLoading.value
      ? circleProgressIndCustom()
      : controller.rewardLevelList.isEmpty
          ? noDataFound()
          : ListView.builder(
              itemCount: controller.rewardLevelList.length,
              itemBuilder: (context, i) {
                RewardLevelModel data = controller.rewardLevelList[i];
                return Container(
                  // padding: const EdgeInsets.all(8.0),
                  margin: EdgeInsets.only(top: 10.0, left: 16.w, right: 16.w),
                  decoration: BoxDecoration(
                      color: ColorUtility.color050505.withValues(alpha: 0.10),
                        border: Border.all(
                            color: ColorUtility.color999999, width: 0.5),
                      borderRadius: BorderRadius.circular(12.0),
                      // gradient: LinearGradient(
                      //     colors: ColorUtility.borderButtonColor)
                          ),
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
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      "Total NFT",
                                      style: StyleUtility
                                          .soraRegular2F3034TextStyle
                                          .copyWith(
                                              color: ColorUtility.color999999,
                                              fontSize:
                                                  TextSizeUtility.textSize12.sp),
                                    ),
                                    SizedBox(
                                      height: 7.h,
                                    ),
                                    Text(
                                      data.count,
                                      style: StyleUtility
                                          .soraRegular2F3034TextStyle
                                          .copyWith(
                                              color: ColorUtility.colorFBF8FF,
                                              fontSize:
                                                  TextSizeUtility.textSize14.sp),
                                    ),
                                  ],
                                ),
                                // Column(
                                //   crossAxisAlignment: CrossAxisAlignment.end,
                                //   children: [
                                //     Text(
                                //       "Level",
                                //       style: StyleUtility.soraRegular2F3034TextStyle
                                //           .copyWith(
                                //               color: ColorUtility.color999999,
                                //               fontSize:
                                //                   TextSizeUtility.textSize12.sp),
                                //     ),
                                //     SizedBox(
                                //       height: 7.h,
                                //     ),
                                //     Text(
                                //       data.level,
                                //       style: StyleUtility.soraRegular2F3034TextStyle
                                //           .copyWith(
                                //               color: ColorUtility.colorFBF8FF,
                                //               fontSize:
                                //                   TextSizeUtility.textSize14.sp),
                                //     ),
                                //   ],
                                // )
                              ],
                            ),
                            SizedBox(
                              height: 10.h,
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      "Total Amount",
                                      style: StyleUtility
                                          .soraRegular2F3034TextStyle
                                          .copyWith(
                                              color: ColorUtility.color999999,
                                              fontSize:
                                                  TextSizeUtility.textSize12.sp),
                                    ),
                                    SizedBox(
                                      height: 7.h,
                                    ),
                                    Text(
                                      "${data.amount} MNT",
                                      style: StyleUtility
                                          .soraRegular2F3034TextStyle
                                          .copyWith(
                                              color: ColorUtility.colorFBF8FF,
                                              fontSize:
                                                  TextSizeUtility.textSize14.sp),
                                    ),
                                  ],
                                ),
                                // data.status.toLowerCase() == 'rejected'
                                //     ||
                                //             data.status.toLowerCase() == 'pending'
                                //     ? Container()
                                //     :
                                // Column(
                                //   crossAxisAlignment: CrossAxisAlignment.end,
                                //   children: [
                                //     Text(
                                //       "Percent",
                                //       style: StyleUtility.soraRegular2F3034TextStyle
                                //           .copyWith(
                                //               color: ColorUtility.color999999,
                                //               fontSize:
                                //                   TextSizeUtility.textSize12.sp),
                                //     ),
                                //     SizedBox(
                                //       height: 7.h,
                                //     ),
                                //     Text(
                                //       '${data.percent}%',
                                //       style: StyleUtility.soraRegular2F3034TextStyle
                                //           .copyWith(
                                //               color: ColorUtility.colorFBF8FF,
                                //               fontSize:
                                //                   TextSizeUtility.textSize14.sp),
                                //     )
                                //   ],
                                // )
                              ],
                            ),
                            SizedBox(
                              height: 10.h,
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      "Date",
                                      style: StyleUtility
                                          .soraRegular2F3034TextStyle
                                          .copyWith(
                                              color: ColorUtility.color999999,
                                              fontSize:
                                                  TextSizeUtility.textSize12.sp),
                                    ),
                                    SizedBox(
                                      height: 7.h,
                                    ),
                                    Text(
                                      data.datetime,
                                      style: StyleUtility
                                          .soraRegular2F3034TextStyle
                                          .copyWith(
                                              color: ColorUtility.colorFBF8FF,
                                              fontSize:
                                                  TextSizeUtility.textSize14.sp),
                                    ),
                                  ],
                                ),
                                CustomButton(
                                  buttonText: AppStrings.buttonViewDetail,
                                  onTap: () {
                                    Routes.loyaltyProgramDetailScreen(data.date);
                                  },
                                  height: 30.h,
                                  width: 90.w,
                                  fontsize: 10.sp,
                                )
                                // Column(
                                //   crossAxisAlignment: CrossAxisAlignment.end,
                                //   children: [
                                //     Text(
                                //       "",
                                //       style: StyleUtility.soraRegular2F3034TextStyle
                                //           .copyWith(
                                //               color: ColorUtility.color999999,
                                //               fontSize:
                                //                   TextSizeUtility.textSize12.sp),
                                //     ),
                                //     Text(
                                //       "",
                                //       style: StyleUtility.soraRegular2F3034TextStyle
                                //           .copyWith(
                                //               color: ColorUtility.colorFBF8FF,
                                //               fontSize:
                                //                   TextSizeUtility.textSize14.sp),
                                //     ),
                                //   ],
                                // )
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              }));
}
