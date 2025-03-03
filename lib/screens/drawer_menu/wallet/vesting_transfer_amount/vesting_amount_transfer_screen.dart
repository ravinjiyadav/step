import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/logger/app_logger.dart';
import 'package:step_app/screens/drawer_menu/wallet/vesting_transfer_amount/vesting_transfer_amount_controller.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/const_funtions.dart';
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
        appBar: appbarOnlyTitleCenter("Vesting Wallet Details",
            centerTitle: false, isBackBtnShow: true),
        body: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Container(
                //   width: getWidth(),
                //   padding: EdgeInsets.all(8.sp),
                //   decoration: BoxDecoration(
                //       border: Border(
                //     bottom: BorderSide(
                //       color: ColorUtility.color999999.withValues(alpha: 0.25),
                //       width: 1.0,
                //     ),
                //     top: BorderSide(
                //       color: ColorUtility.color999999.withValues(alpha: 0.25),
                //       width: 1.0,
                //     ),
                //   )),
                //   child: Text(
                //     "Transfer amount",
                //     textAlign: TextAlign.center,
                //     style: StyleUtility.ts16white400SoroFBF8FF,
                //   ),
                // ),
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
                        itemCount: controller.vestingWalletHistoryList.length +
                            (controller.hasMore.value ? 1 : 0),
                        itemBuilder: (context, index) {
                          if (index ==
                                  controller.vestingWalletHistoryList.length &&
                              controller.vestingWalletHistoryList.isNotEmpty) {
                            return SizedBox(
                                height: 200, child: circleProgressIndCustom());
                          }

                          var data = controller.vestingWalletHistoryList[index];
                          return Container(
                            margin: EdgeInsets.only(top: 20.0),
                            decoration: BoxDecoration(
                              color: ColorUtility.color151515,
                              borderRadius: BorderRadius.circular(8.0),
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
                                      borderRadius: BorderRadius.only(
                                        topRight: Radius.circular(8.w),
                                        topLeft: Radius.circular(8.w),
                                      ),
                                      gradient: LinearGradient(
                                          colors: ColorUtility
                                              .borderColor30opacity)),
                                  // child: Row(
                                  //   children: [
                                  //     Text(
                                  //         "Released MNT",
                                  //         style: StyleUtility
                                  //             .soraRegular999999TextStyle
                                  //             .copyWith(
                                  //                 fontSize: TextSizeUtility
                                  //                     .textSize12.sp)),
                                  //     Container()
                                  //   ],
                                  // ),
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
                                            "Amount",
                                            style: StyleUtility
                                                .soraRegular999999TextStyle
                                                .copyWith(
                                                    fontSize: TextSizeUtility
                                                        .textSize10.sp),
                                          ),
                                          SizedBox(
                                            height: 7.h,
                                          ),
                                          Text(
                                            "${data.amount ?? 0} MNT",
                                            style: StyleUtility
                                                .soraRegular999999TextStyle
                                                .copyWith(
                                                    color: ColorUtility
                                                        .colorFBF8FF,
                                                    fontSize: TextSizeUtility
                                                        .textSize12.sp),
                                          )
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
                                                    fontSize: TextSizeUtility
                                                        .textSize10.sp),
                                          ),
                                          SizedBox(
                                            height: 2.h,
                                          ),
                                          Text(
                                            data.releaseDate ?? "",
                                            style: StyleUtility
                                                .soraRegular2F3034TextStyle
                                                .copyWith(
                                                    color: ColorUtility
                                                        .colorFBF8FF,
                                                    fontSize: TextSizeUtility
                                                        .textSize12.sp),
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
                                                    fontSize: TextSizeUtility
                                                        .textSize12.sp),
                                          ),
                                          SizedBox(
                                            height: 7.h,
                                          ),
                                          Text(
                                            data.status ?? "",
                                            style: StyleUtility
                                                .soraRegular2F3034TextStyle
                                                .copyWith(
                                                    color: ColorUtility
                                                        .colorFBF8FF,
                                                    // color:
                                                    //     ColorUtility.color20CA3B,
                                                    fontSize: TextSizeUtility
                                                        .textSize12.sp),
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

                  // ListView.builder(
                  //     itemCount: 20,
                  //     shrinkWrap: true,
                  //     padding: EdgeInsets.only(top: 10.0),
                  //     itemBuilder: (context, i) {
                  //       return Container(
                  //         margin: EdgeInsets.only(top: 20.0),
                  //         decoration: BoxDecoration(
                  //           color: ColorUtility.color151515,
                  //           borderRadius: BorderRadius.circular(8.0),
                  //         ),
                  //         child: Column(
                  //           children: [
                  //             Container(
                  //               height: 24.h,
                  //               padding: EdgeInsets.symmetric(
                  //                 horizontal: 8.w,
                  //               ),
                  //               alignment: Alignment.center,
                  //               decoration: BoxDecoration(
                  //                   borderRadius: BorderRadius.only(
                  //                     topRight: Radius.circular(8.w),
                  //                     topLeft: Radius.circular(8.w),
                  //                   ),
                  //                   gradient: LinearGradient(
                  //                       colors:
                  //                           ColorUtility.borderColor30opacity)),
                  //               child: Row(
                  //                 children: [
                  //                   Text("Released MNT",
                  //                       style: StyleUtility
                  //                           .soraRegular999999TextStyle
                  //                           .copyWith(
                  //                               fontSize: TextSizeUtility
                  //                                   .textSize12.sp)),
                  //                   Container()
                  //                 ],
                  //               ),
                  //             ),
                  //             Padding(
                  //               padding: EdgeInsets.all(8.w),
                  //               child: Row(
                  //                 mainAxisAlignment:
                  //                     MainAxisAlignment.spaceBetween,
                  //                 children: [
                  //                   Column(
                  //                     crossAxisAlignment:
                  //                         CrossAxisAlignment.start,
                  //                     children: [
                  //                       Text(
                  //                         "Amount",
                  //                         style: StyleUtility
                  //                             .soraRegular999999TextStyle
                  //                             .copyWith(
                  //                                 fontSize: TextSizeUtility
                  //                                     .textSize10.sp),
                  //                       ),
                  //                       SizedBox(
                  //                         height: 7.h,
                  //                       ),
                  //                       Text(
                  //                         "500 MNT",
                  //                         style: StyleUtility
                  //                             .soraRegular999999TextStyle
                  //                             .copyWith(
                  //                                 color:
                  //                                     ColorUtility.colorFBF8FF,
                  //                                 fontSize: TextSizeUtility
                  //                                     .textSize12.sp),
                  //                       )
                  //                     ],
                  //                   ),
                  //                   Column(
                  //                     crossAxisAlignment:
                  //                         CrossAxisAlignment.start,
                  //                     children: [
                  //                       Text(
                  //                         "Date",
                  //                         style: StyleUtility
                  //                             .soraRegular999999TextStyle
                  //                             .copyWith(
                  //                                 fontSize: TextSizeUtility
                  //                                     .textSize10.sp),
                  //                       ),
                  //                       SizedBox(
                  //                         height: 2.h,
                  //                       ),
                  //                       Text(
                  //                         "10/08/23",
                  //                         style: StyleUtility
                  //                             .soraRegular2F3034TextStyle
                  //                             .copyWith(
                  //                                 color:
                  //                                     ColorUtility.colorFBF8FF,
                  //                                 fontSize: TextSizeUtility
                  //                                     .textSize12.sp),
                  //                       ),
                  //                     ],
                  //                   ),
                  //                   Column(
                  //                     crossAxisAlignment:
                  //                         CrossAxisAlignment.start,
                  //                     children: [
                  //                       Text(
                  //                         "Status",
                  //                         style: StyleUtility
                  //                             .soraRegular999999TextStyle
                  //                             .copyWith(
                  //                                 fontSize: TextSizeUtility
                  //                                     .textSize12.sp),
                  //                       ),
                  //                       SizedBox(
                  //                         height: 7.h,
                  //                       ),
                  //                       Text(
                  //                         "Success",
                  //                         style: StyleUtility
                  //                             .soraRegular2F3034TextStyle
                  //                             .copyWith(
                  //                                 color:
                  //                                     ColorUtility.colorFBF8FF,
                  //                                 // color:
                  //                                 //     ColorUtility.color20CA3B,
                  //                                 fontSize: TextSizeUtility
                  //                                     .textSize12.sp),
                  //                       ),
                  //                     ],
                  //                   ),
                  //                 ],
                  //               ),
                  //             ),
                  //           ],
                  //         ),
                  //       );
                  //
                  //       // Container(
                  //       //     margin: EdgeInsets.only(top: 15.0),
                  //       //     padding: EdgeInsets.all(8.w),
                  //       //     decoration: BoxDecoration(
                  //       //       color: ColorUtility.color151515,
                  //       //       borderRadius: BorderRadius.circular(8.0),
                  //       //     ),
                  //       //     child:
                  //
                  //       //     RichText(
                  //       //       text: TextSpan(
                  //       //         style: StyleUtility.soraRegular999999TextStyle
                  //       //             .copyWith(
                  //       //           fontSize: 14.sp,
                  //       //         ),
                  //       //         children: const <TextSpan>[
                  //       //           TextSpan(
                  //       //               text: '100',
                  //       //               style: TextStyle(
                  //       //                 color: ColorUtility.colorFBF8FF,
                  //       //               )),
                  //       //           TextSpan(
                  //       //             text:
                  //       //                 ' MNT will be Released on 25th Feb 2026',
                  //       //           ),
                  //       //         ],
                  //       //       ),
                  //       //     ));
                  //     }),
                )
              ],
            )));
  }
}
