import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/logger/app_logger.dart';
import 'package:step_app/networking/uitil_function.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/utilities/text_size_utility.dart';
import 'package:step_app/widgets/appbars/common_appbar.dart';
import 'package:step_app/widgets/no_data_found.dart';
import 'loyalty_program_detail_controller.dart';
import 'loyalty_program_detail_model.dart';

class LoyaltyProgramDetailScreen extends StatefulWidget {
  // ignore: prefer_const_constructors_in_immutables
  LoyaltyProgramDetailScreen({Key? key}) : super(key: key);

  @override
  State<LoyaltyProgramDetailScreen> createState() =>
      _LoyaltyProgramDetailScreenState();
}

class _LoyaltyProgramDetailScreenState
    extends State<LoyaltyProgramDetailScreen> {
  final ScrollController _scrollController = ScrollController();

  final LoyaltyProgramDetailController controller = Get.find();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(() {
      if (_scrollController.position.pixels ==
          _scrollController.position.maxScrollExtent) {
        controller.getLoyaltyBonusDetailsApi(isLoadMore: true);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: appbarOnlyTitleCenter('Loyalty Bonus Details',
          isBackBtnShow: true, centerTitle: false),
      body: Obx(() => controller.isLoading.value
          ? circleProgressIndCustom()
          : controller.loyaltyProgramDetailModel.isEmpty
              ? noDataFound()
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Padding(
                      padding: EdgeInsets.only(
                          left: 16.w, right: 16.w, bottom: 10.h),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Text(
                            "Date : ",
                            style: StyleUtility.soraRegular2F3034TextStyle
                                .copyWith(
                                    color: ColorUtility.colorFBF8FF,
                                    fontSize: TextSizeUtility.textSize14.sp),
                          ),
                          SizedBox(height: 7.h),
                          Text(
                            dateTimeFormatedDMMHHMMAm(Get.arguments["date"]),
                            style: StyleUtility.soraRegular2F3034TextStyle
                                .copyWith(
                                    color: ColorUtility.colorFBF8FF,
                                    fontSize: TextSizeUtility.textSize14.sp),
                          ),
                        ],
                      ),
                    ),
                    Expanded(
                      child: ListView.builder(
                          controller: _scrollController,
                          itemCount:
                              controller.loyaltyProgramDetailModel.length,
                          // Add 1 for loader
                          itemBuilder: (context, index) {
                            AppLogger.logD(
                                "Condition ${index == controller.loyaltyProgramDetailModel.length}");

                            // if (index == controller.loyaltyProgramDetailModel.length) {
                            //   AppLogger.logD("Loading more ui");
                            //   AppLogger.logD("Loading more ui ${controller.isLoadingMore.value}");
                            //   return controller.isLoadingMore.value == true
                            //       ? Padding(
                            //           padding: const EdgeInsets.all(16.0),
                            //           child: Container(
                            //
                            //             height: 100,
                            //             child: circleProgressIndCustom(),
                            //           ),
                            //         )
                            //       : SizedBox(); // Otherwise, return an empty container
                            // }
                            //
                            Rows data =
                                controller.loyaltyProgramDetailModel[index];
                            return Container(
                              margin: EdgeInsets.only(
                                  top: 10.0, left: 16.w, right: 16.w),
                              decoration: BoxDecoration(
                                color: ColorUtility.color050505
                                    .withValues(alpha: 0.10),
                                border: Border.all(
                                    color: ColorUtility.color999999,
                                    width: 0.5),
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
                                                    color: ColorUtility
                                                        .color999999,
                                                    fontSize: TextSizeUtility
                                                        .textSize12.sp),
                                          ),
                                          SizedBox(height: 7.h),
                                          Text(
                                            data.uniqueid ?? "",
                                            style: StyleUtility
                                                .soraRegular2F3034TextStyle
                                                .copyWith(
                                                    color: ColorUtility
                                                        .colorFBF8FF,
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
                                            "Level",
                                            style: StyleUtility
                                                .soraRegular2F3034TextStyle
                                                .copyWith(
                                                    color: ColorUtility
                                                        .color999999,
                                                    fontSize: TextSizeUtility
                                                        .textSize12.sp),
                                          ),
                                          SizedBox(height: 7.h),
                                          Text(
                                            "${data.level ?? ""}",
                                            style: StyleUtility
                                                .soraRegular2F3034TextStyle
                                                .copyWith(
                                                    color: ColorUtility
                                                        .colorFBF8FF,
                                                    fontSize: TextSizeUtility
                                                        .textSize14.sp),
                                          ),
                                        ],
                                      )
                                    ],
                                  ),
                                  SizedBox(height: 10.h,),
                                  // Divider(
                                  //     color: ColorUtility.color999999
                                  //         .withValues(alpha: 0.20)),
                                  Row(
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
                                                .soraRegular2F3034TextStyle
                                                .copyWith(
                                                    color: ColorUtility
                                                        .color999999,
                                                    fontSize: TextSizeUtility
                                                        .textSize12.sp),
                                          ),
                                          SizedBox(height: 7.h),
                                          Text(
                                            "${data.amount} MNT",
                                            style: StyleUtility
                                                .soraRegular2F3034TextStyle
                                                .copyWith(
                                                    color: ColorUtility
                                                        .colorFBF8FF,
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
                                            "Percent",
                                            style: StyleUtility
                                                .soraRegular2F3034TextStyle
                                                .copyWith(
                                                    color: ColorUtility
                                                        .color999999,
                                                    fontSize: TextSizeUtility
                                                        .textSize12.sp),
                                          ),
                                          SizedBox(height: 7.h),
                                          Text(
                                            '${data.percent}%',
                                            style: StyleUtility
                                                .soraRegular2F3034TextStyle
                                                .copyWith(
                                                    color: ColorUtility
                                                        .colorFBF8FF,
                                                    fontSize: TextSizeUtility
                                                        .textSize14.sp),
                                          )
                                        ],
                                      )
                                    ],
                                  ),
                                  // Divider(
                                  //     color: ColorUtility.color999999
                                  //          .withValues(alpha:0.20)),
                                  // Row(
                                  //   mainAxisAlignment:
                                  //       MainAxisAlignment.spaceBetween,
                                  //   children: [
                                  //     Column(
                                  //       crossAxisAlignment:
                                  //           CrossAxisAlignment.start,
                                  //       children: [
                                  //         Text(
                                  //           "Date",
                                  //           style: StyleUtility
                                  //               .soraRegular2F3034TextStyle
                                  //               .copyWith(
                                  //                   color: ColorUtility
                                  //                       .color999999,
                                  //                   fontSize: TextSizeUtility
                                  //                       .textSize12.sp),
                                  //         ),
                                  //         SizedBox(height: 7.h),
                                  //         Text(
                                  //           data.date ?? "",
                                  //           style: StyleUtility
                                  //               .soraRegular2F3034TextStyle
                                  //               .copyWith(
                                  //                   color: ColorUtility
                                  //                       .colorFBF8FF,
                                  //                   fontSize: TextSizeUtility
                                  //                       .textSize14.sp),
                                  //         ),
                                  //       ],
                                  //     ),
                                  //   ],
                                  // ),
                                  // Divider(
                                  //     color: ColorUtility.color999999
                                  //         .withValues(alpha: 0.20))
                                      ],
                                    ),
                                  )
                                 
                                ],
                              ),
                            );
                          }),
                    ),
                    controller.isLoadingMore.value == true
                        ? Padding(
                            padding: const EdgeInsets.all(16.0),
                            child: SizedBox(
                              height: 50.h,
                              child: circleProgressIndCustom(),
                            ),
                          )
                        : const SizedBox()
                  ],
                )),
    );
  }
}
