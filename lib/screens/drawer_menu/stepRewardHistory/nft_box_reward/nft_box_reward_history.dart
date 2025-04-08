import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/screens/drawer_menu/stepRewardHistory/nft_box_reward/nft_box_reward_controller.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/utilities/text_size_utility.dart';
import 'package:step_app/widgets/no_data_found.dart';

class NftBoxRewardHistory extends StatefulWidget {
  const NftBoxRewardHistory({super.key});

  @override
  State<NftBoxRewardHistory> createState() => _NftBoxRewardHistoryState();
}

class _NftBoxRewardHistoryState extends State<NftBoxRewardHistory> {

  NftBoxRewardController controller = Get.find();


  @override
  void initState() {
    // TODO: implement initState
    super.initState();

  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Padding(
      padding: EdgeInsets.all(8.w),
      child:

      Obx(() {
        if (controller.isLoading.value && controller.boxRewardHistory.isEmpty) {
          return circleProgressIndCustom();
        }

        if (!controller.isLoading.value &&
            controller.boxRewardHistory.isEmpty) {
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
            itemCount: controller.boxRewardHistory.length +
                (controller.hasMore.value ? 1 : 0),
            itemBuilder: (context, index) {
              if (index == controller.boxRewardHistory.length &&
                  controller.boxRewardHistory.isNotEmpty) {
                return SizedBox(
                    height: 200, child: circleProgressIndCustom());
              }

              var boxReward = controller.boxRewardHistory[index];
              return Container(
                margin: EdgeInsets.only(top: 15.h),
                decoration: BoxDecoration(
                    color: ColorUtility.color050505.withValues(alpha: 0.10),
                    border:
                    Border.all(color: ColorUtility.color999999, width: 1.0),
                    borderRadius: BorderRadius.circular(12.0),
                    gradient:
                    LinearGradient(colors: ColorUtility.borderButtonColor)),
                child: Column(
                  children: [
                    Container(
                      padding:
                      EdgeInsets.symmetric(horizontal: 10.0, vertical: 10.h),
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(12.w),
                              topRight: Radius.circular(12.w)),
                          color:
                          ColorUtility.color5383D2.withValues(alpha: 0.20)),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "Date",
                            style: StyleUtility.soraRegularFBF8FFTextStyle
                                .copyWith(fontSize: 10.sp),
                          ),
                          Text(
                            boxReward.rewardDate ?? "",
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
                                    "MNT Reward",
                                    style: StyleUtility.soraRegular999999TextStyle
                                        .copyWith(
                                        fontSize:
                                        TextSizeUtility.textSize12.sp),
                                  ),
                                  SizedBox(
                                    height: 7.h,
                                  ),
                                  Text(
                                    boxReward.reward ?? "",
                                    // "${stepRewardHistoryModel.amount} MNT",
                                    style: StyleUtility
                                        .soraSemiBoldD0D0D0TextStyle
                                        .copyWith(
                                        fontSize:
                                        TextSizeUtility.textSize12.sp),
                                  ),
                                ],
                              ),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "% Reward",
                                    style: StyleUtility.soraRegular999999TextStyle
                                        .copyWith(
                                        fontSize:
                                        TextSizeUtility.textSize12.sp),
                                  ),
                                  SizedBox(
                                    height: 7.h,
                                  ),
                                  Text(
                                    boxReward.rewardPercent ?? "",
                                    // "${stepRewardHistoryModel.amount} MNT",
                                    style: StyleUtility
                                        .soraSemiBoldD0D0D0TextStyle
                                        .copyWith(
                                        fontSize:
                                        TextSizeUtility.textSize12.sp),
                                  ),
                                ],
                              ),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  Text(
                                    "Step Count",
                                    style: StyleUtility.soraRegular999999TextStyle
                                        .copyWith(
                                        fontSize:
                                        TextSizeUtility.textSize12.sp),
                                  ),
                                  SizedBox(
                                    height: 7.h,
                                  ),
                                  Text(
                                    boxReward.steps ?? "",
                                    // stepRewardHistoryModel.steps
                                    //     .toString(),
                                    style: StyleUtility
                                        .soraSemiBoldD0D0D0TextStyle
                                        .copyWith(
                                        color: ColorUtility.colorD0D0D0,
                                        fontSize:
                                        TextSizeUtility.textSize12.sp),
                                  ),
                                ],
                              )
                            ],
                          ),
                          SizedBox(
                            height: 10.h,
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text(
                                "MNT Price",
                                style: StyleUtility.soraRegular999999TextStyle
                                    .copyWith(
                                    fontSize: TextSizeUtility.textSize12.sp),
                              ),
                              SizedBox(
                                height: 7.h,
                              ),
                              Text(
                                boxReward.mntPrice ?? "",
                                // stepRewardHistoryModel.steps
                                //     .toString(),
                                style: StyleUtility.soraSemiBold56E3FFTextStyle
                                    .copyWith(
                                    fontSize: TextSizeUtility.textSize12.sp),
                              ),
                            ],
                          )
                        ],
                      ),
                    )
                  ],
                ),
              );
            },
          ),
        );
      })



      // ListView.builder(
      //     itemCount: 10,
      //     shrinkWrap: true,
      //     itemBuilder: (context, i) {
      //       return Container(
      //         margin: EdgeInsets.only(top: 15.h),
      //         decoration: BoxDecoration(
      //             color: ColorUtility.color050505.withValues(alpha: 0.10),
      //             border:
      //                 Border.all(color: ColorUtility.color999999, width: 1.0),
      //             borderRadius: BorderRadius.circular(12.0),
      //             gradient:
      //                 LinearGradient(colors: ColorUtility.borderButtonColor)),
      //         child: Column(
      //           children: [
      //             Container(
      //               padding:
      //                   EdgeInsets.symmetric(horizontal: 10.0, vertical: 10.h),
      //               decoration: BoxDecoration(
      //                   borderRadius: BorderRadius.only(
      //                       topLeft: Radius.circular(12.w),
      //                       topRight: Radius.circular(12.w)),
      //                   color:
      //                       ColorUtility.color5383D2.withValues(alpha: 0.20)),
      //               child: Row(
      //                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
      //                 children: [
      //                   Text(
      //                     "Date",
      //                     style: StyleUtility.soraRegularFBF8FFTextStyle
      //                         .copyWith(fontSize: 10.sp),
      //                   ),
      //                   Text(
      //                     "23/12/2025",
      //                     // stepRewardHistoryModel.datetime,
      //                     style: StyleUtility.soraRegularFBF8FFTextStyle
      //                         .copyWith(fontSize: 10.sp),
      //                   ),
      //                 ],
      //               ),
      //             ),
      //             Padding(
      //               padding: EdgeInsets.all(10.w),
      //               child: Column(
      //                 crossAxisAlignment: CrossAxisAlignment.start,
      //                 children: [
      //                   Row(
      //                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
      //                     children: [
      //                       Column(
      //                         crossAxisAlignment: CrossAxisAlignment.start,
      //                         children: [
      //                           Text(
      //                             "MNT Reward",
      //                             style: StyleUtility.soraRegular999999TextStyle
      //                                 .copyWith(
      //                                     fontSize:
      //                                         TextSizeUtility.textSize12.sp),
      //                           ),
      //                           SizedBox(
      //                             height: 7.h,
      //                           ),
      //                           Text(
      //                             '1.00000565',
      //                             // "${stepRewardHistoryModel.amount} MNT",
      //                             style: StyleUtility
      //                                 .soraSemiBoldD0D0D0TextStyle
      //                                 .copyWith(
      //                                     fontSize:
      //                                         TextSizeUtility.textSize12.sp),
      //                           ),
      //                         ],
      //                       ),
      //                       Column(
      //                         crossAxisAlignment: CrossAxisAlignment.start,
      //                         children: [
      //                           Text(
      //                             "% Reward",
      //                             style: StyleUtility.soraRegular999999TextStyle
      //                                 .copyWith(
      //                                     fontSize:
      //                                         TextSizeUtility.textSize12.sp),
      //                           ),
      //                           SizedBox(
      //                             height: 7.h,
      //                           ),
      //                           Text(
      //                             '0.5%',
      //                             // "${stepRewardHistoryModel.amount} MNT",
      //                             style: StyleUtility
      //                                 .soraSemiBoldD0D0D0TextStyle
      //                                 .copyWith(
      //                                     fontSize:
      //                                         TextSizeUtility.textSize12.sp),
      //                           ),
      //                         ],
      //                       ),
      //                       Column(
      //                         crossAxisAlignment: CrossAxisAlignment.end,
      //                         children: [
      //                           Text(
      //                             "Step Count",
      //                             style: StyleUtility.soraRegular999999TextStyle
      //                                 .copyWith(
      //                                     fontSize:
      //                                         TextSizeUtility.textSize12.sp),
      //                           ),
      //                           SizedBox(
      //                             height: 7.h,
      //                           ),
      //                           Text(
      //                             '4,000',
      //                             // stepRewardHistoryModel.steps
      //                             //     .toString(),
      //                             style: StyleUtility
      //                                 .soraSemiBoldD0D0D0TextStyle
      //                                 .copyWith(
      //                                     color: ColorUtility.colorD0D0D0,
      //                                     fontSize:
      //                                         TextSizeUtility.textSize12.sp),
      //                           ),
      //                         ],
      //                       )
      //                     ],
      //                   ),
      //                   SizedBox(
      //                     height: 10.h,
      //                   ),
      //                   Column(
      //                     crossAxisAlignment: CrossAxisAlignment.end,
      //                     children: [
      //                       Text(
      //                         "MNT Price",
      //                         style: StyleUtility.soraRegular999999TextStyle
      //                             .copyWith(
      //                                 fontSize: TextSizeUtility.textSize12.sp),
      //                       ),
      //                       SizedBox(
      //                         height: 7.h,
      //                       ),
      //                       Text(
      //                         '\$0.08503',
      //                         // stepRewardHistoryModel.steps
      //                         //     .toString(),
      //                         style: StyleUtility.soraSemiBold56E3FFTextStyle
      //                             .copyWith(
      //                                 fontSize: TextSizeUtility.textSize12.sp),
      //                       ),
      //                     ],
      //                   )
      //                 ],
      //               ),
      //             )
      //           ],
      //         ),
      //       );
      //     }),
      // )
    ));
  }
}
