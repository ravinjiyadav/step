// // ignore_for_file: prefer_const_literals_to_create_immutables

// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:get/get.dart';
// import 'package:screenshot/screenshot.dart';
// import 'package:step_app/screens/bottomNavigation/activities/activities_controller.dart';
// import 'package:step_app/screens/bottomNavigation/activities/activities_widget.dart';
// import 'package:step_app/utilities/const_funtions.dart';
// import 'package:step_app/utilities/style_utility.dart';
// import 'package:step_app/widgets/no_data_found.dart';
// import 'package:step_app/widgets/screenshot/screenshot_controller.dart';

// class ActivitiesScreen extends StatefulWidget {
//   const ActivitiesScreen({super.key});

//   @override
//   State<ActivitiesScreen> createState() => _ActivitiesScreenState();
// }

// class _ActivitiesScreenState extends State<ActivitiesScreen> {
//   final ActivitiesController controller = Get.find();
//   final ScreenShotCaptureController screenshotController = Get.find();

//   @override
//   void initState() {
//     super.initState();

//     // printDebugCustom("Total steps is ${context.read<DashBoardScreenProvider>().totalSteps}");

//     // printDebugCustom('Total step: ${NavigationService.navigatorKey.currentContext?.read<DashBoardScreenProvider>().totalSteps.toString()}');
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         centerTitle: true,
//         backgroundColor: Colors.transparent,
//         title: Text(
//           "Activity",
//           style: StyleUtility.soraRegularWhiteTextStyle,
//         ),
//         actions: [
//           InkWell(
//             onTap: () {
//               screenshotController
//                   .screenShotCapture(controller.isLoadingScreenShot);
//             },
//             child: const Icon(
//               Icons.share,
//               color: Colors.white60,
//             ),
//           ),
//           sizedboxWidth(20)
//         ],
//       ),
//       body: SafeArea(
//         child: Padding(
//             padding: EdgeInsets.symmetric(horizontal: 16.w),
//             child: Obx(
//               () => Stack(
//                 children: [
//                   Screenshot(
//                     controller: screenshotController.screenshotController,
//                     child: SingleChildScrollView(
//                       child: Container(
//                         color: Colors.black,
//                         child: Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             sizedboxheight(10.0),
//                             dailyStepsDetails(controller),
//                             sizedboxheight(20.0),
//                             tabRowactivity(controller),
//                             sizedboxheight(20.0),
//                             barChart(controller),
//                               sizedboxheight(10.0),
//                             highestRecordList(controller)
//                           ],
//                         ),
//                       ),
//                     ),
//                   ),
//                   Obx(() => controller.isLoadingScreenShot.value
//                       ? circleProgressIndCustomDialogBehv()
//                       : Container())
//                 ],
//               ),
//             )),
//       ),
//     );
//   }
// }

//********************************************************   Modification Phase 3 In Activity Screen *********************************************************************/

// import 'package:fl_chart/fl_chart.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:get/get.dart';
// import 'package:step_app/screens/bottomNavigation/activities/activities_controller.dart';
// import 'package:step_app/screens/bottomNavigation/activities/activities_widget.dart';
// import 'package:step_app/screens/bottomNavigation/activities/fl_bar_column_chart_widget.dart';
// import 'package:step_app/screens/bottomNavigation/common_header/common_menu_header.dart';
// import 'package:step_app/utilities/color_utility.dart';
// import 'package:step_app/utilities/const_funtions.dart';
// import 'package:step_app/utilities/enum.dart';
// import 'package:step_app/utilities/image_utility.dart';
// import 'package:step_app/utilities/style_utility.dart';
// import 'package:step_app/widgets/no_data_found.dart';

// class ActivitiesScreen extends StatefulWidget {
//   const ActivitiesScreen({super.key});

//   @override
//   State<ActivitiesScreen> createState() => _ActivitiesScreenState();
// }

// class _ActivitiesScreenState extends State<ActivitiesScreen> {
//   final ActivitiesController controller = Get.find();

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//         body:
//         SafeArea(
//             child: Container(
//       decoration: BoxDecoration(),
//       child: Obx(() {
//         return Stack(children: [

//           Padding(
//             padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 CommonMenuHeader(),
//                 SizedBox(
//                   height: 10.h,
//                 ),
//                 Text(
//                   "Your Activity",
//                   style: StyleUtility.soraBoldFBF8FFTextStyle
//                       .copyWith(fontSize: 24.sp),
//                 ),
//                 SizedBox(
//                   height: 12.h,
//                 ),
//                 Row(
//                   children: [
//                     Expanded(
//                       child: GestureDetector(
//                         onTap: () async {
//                           await controller.onClickTab(ActivityTab.week);
//                         },
//                         child: Container(
//                           padding: EdgeInsets.all(8.0),
//                           alignment: Alignment.center,
//                           decoration: BoxDecoration(
//                             borderRadius: BorderRadius.circular(12.0),
//                             gradient:
//                                 controller.tabSelected.value == ActivityTab.week
//                                     ? pinkGradient
//                                     : disableGradient,
//                           ),
//                           child: Obx(() {
//                             return Text(
//                               "Week",
//                               style: StyleUtility.soraRegularWhiteTextStyle
//                                   .copyWith(
//                                       fontSize: 14.sp,
//                                       fontWeight: FontWeight.w600,
//                                       color: controller.tabSelected.value ==
//                                               ActivityTab.week
//                                           ? ColorUtility.whiteColor
//                                           : ColorUtility
//                                               .colorDBDBDB), // Non-selected text style
//                             );
//                           }),
//                         ),
//                       ),
//                     ),
//                     SizedBox(
//                       width: 10.w,
//                     ),
//                     Expanded(
//                       child: GestureDetector(
//                         onTap: () async {
//                           await controller.onClickTab(ActivityTab.month);
//                         },
//                         child: Container(
//                           padding: EdgeInsets.all(8.0),
//                           alignment: Alignment.center,
//                           decoration: BoxDecoration(
//                             borderRadius: BorderRadius.circular(12.0),
//                             gradient: controller.tabSelected.value ==
//                                     ActivityTab.month
//                                 ? pinkGradient
//                                 : disableGradient,
//                           ),
//                           child: Text(
//                             "Month",
//                             style: StyleUtility.soraRegularWhiteTextStyle.copyWith(
//                                 fontSize: 14.sp,
//                                 fontWeight: FontWeight.w600,
//                                 color: controller.tabSelected.value ==
//                                         ActivityTab.month
//                                     ? ColorUtility.whiteColor
//                                     : ColorUtility
//                                         .colorDBDBDB), // Non-selected text style
//                           ),
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//                 SizedBox(
//                   height: 32.h,
//                 ),
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     Expanded(
//                       child: Column(
//                         children: [
//                           Row(
//                             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                             children: [
//                               Row(
//                                 children: [
//                                   SizedBox(
//                                       height: 24.h,
//                                       width: 24.w,
//                                       child:
//                                           Image.asset(ImageUtility.stepIcon)),
//                                   SizedBox(width: 8.w),
//                                   Text(
//                                     "Steps",
//                                     style: StyleUtility
//                                         .soraRegularDBDBDBTextStyle
//                                         .copyWith(fontSize: 14.sp),
//                                   )
//                                 ],
//                               ),
//                               Text(
//                                 "${controller.activityWeekMonthModel.value.totalSteps} Steps",
//                                 style: StyleUtility.soraRegularE8E8E8TextStyle
//                                     .copyWith(
//                                         color: ColorUtility.colorE8E8E8,
//                                         fontWeight: FontWeight.w600,
//                                         fontSize: 18.sp),
//                               ),
//                             ],
//                           ),
//                           SizedBox(
//                             height: 8.h,
//                           ),
//                           Row(
//                             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                             children: [
//                               Row(
//                                 children: [
//                                   SizedBox(
//                                       height: 24.h,
//                                       width: 24.w,
//                                       child:
//                                           Image.asset(ImageUtility.goalIcon)),
//                                   SizedBox(width: 8.w),
//                                   Text(
//                                     "Goal",
//                                     style: StyleUtility
//                                         .soraRegularDBDBDBTextStyle
//                                         .copyWith(fontSize: 14.sp),
//                                   )
//                                 ],
//                               ),
//                               Text(
//                                 "${controller.activityWeekMonthModel.value.totalGoal} Steps",
//                                 style: StyleUtility.soraRegularE8E8E8TextStyle
//                                     .copyWith(fontSize: 14.sp),
//                               )
//                             ],
//                           ),
//                           SizedBox(
//                             height: 8.h,
//                           ),
//                           Row(
//                             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                             children: [
//                               Row(
//                                 children: [
//                                   SizedBox(
//                                       height: 24.h,
//                                       width: 24.w,
//                                       child: Image.asset(
//                                           ImageUtility.calenderIcon)),
//                                   SizedBox(width: 8.w),
//                                   Text(
//                                     "Date",
//                                     style: StyleUtility
//                                         .soraRegularDBDBDBTextStyle
//                                         .copyWith(fontSize: 14.sp),
//                                   ),
//                                 ],
//                               ),
//                               Text(
//                                 "25-March-2025",
//                                 style: StyleUtility.soraRegularE8E8E8TextStyle
//                                     .copyWith(fontSize: 14.sp),
//                               )
//                             ],
//                           ),
//                         ],
//                       ),
//                     ),
//                     // Expanded(
//                     //   child: Column(
//                     //     children: [
//                     //       Text(
//                     //         "${controller.activityWeekMonthModel.value.totalSteps} Steps",
//                     //         style: StyleUtility.soraRegularE8E8E8TextStyle
//                     //             .copyWith(
//                     //                 color: ColorUtility.colorE8E8E8,
//                     //                 fontWeight: FontWeight.w600,
//                     //                 fontSize: 18.sp),
//                     //       ),
//                     //       SizedBox(
//                     //         height: 8.h,
//                     //       ),
//                     //       Text(
//                     //         "${controller.activityWeekMonthModel.value.totalGoal} Steps",
//                     //         style: StyleUtility.soraRegularE8E8E8TextStyle
//                     //             .copyWith(fontSize: 14.sp),
//                     //       )
//                     //     ],
//                     //   ),
//                     // )
//                   ],
//                 ),
//                 barChart(controller),
//                 SizedBox(
//                   height: 15.h,
//                 ),
//                 // highestRecordList(controller)
//               ],
//               // ),
//             ),
//           ),
//         ]);
//       }),
//     )));

//   }
// }

//********************************************************   Modification Phase 3 In Activity Screen *********************************************************************/

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/screens/bottomNavigation/activities/activities_controller.dart';
import 'package:step_app/screens/bottomNavigation/activities/activities_widget.dart';
import 'package:step_app/screens/bottomNavigation/common_header/common_menu_header.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/common_method.dart';
import 'package:step_app/utilities/enum.dart';
import 'package:step_app/utilities/image_utility.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/utilities/text_size_utility.dart';
import 'package:step_app/widgets/footer_gif_widget.dart';

class ActivitiesScreen extends StatefulWidget {
  const ActivitiesScreen({super.key});

  @override
  State<ActivitiesScreen> createState() => _ActivitiesScreenState();
}

class _ActivitiesScreenState extends State<ActivitiesScreen> {
  final ActivitiesController controller = Get.find();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Obx(() => SafeArea(
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                  SizedBox(height: 5.h),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16.w),
                    child: CommonMenuHeader(),
                  ),
                  Expanded(
                      child: Stack(children: [
                    FooterGifWidget(),
                    // Positioned(
                    //   bottom: 0.0,
                    //   child: SizedBox(
                    //     height: 198.h,
                    //     child: Image.asset(
                    //       // ImageUtility.commonFooterBgImg,
                    //       ImageUtility.dashboardFooterGif,
                    //       fit: BoxFit.cover,
                    //     ),
                    //   ),
                    // ),
                    SingleChildScrollView(
                        child: Padding(
                      padding: EdgeInsets.symmetric(
                          horizontal: 16.w, vertical: 12.h),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Your Activity",
                            style: StyleUtility.ts24white600SoroFBF8FF.copyWith(
                                fontSize: TextSizeUtility.textSize18.sp),
                          ),
                          SizedBox(
                            height: 12.h,
                          ),
                          Obx(
                            () => Row(
                              children: [
                                Expanded(
                                  child: GestureDetector(
                                    onTap: () async {
                                      await controller
                                          .onClickTab(ActivityTab.week);
                                    },
                                    child: Container(
                                      padding: EdgeInsets.all(8.w),
                                      alignment: Alignment.center,
                                      decoration: BoxDecoration(
                                        borderRadius:
                                            BorderRadius.circular(12.0),
                                        gradient:
                                            controller.tabSelected.value ==
                                                    ActivityTab.week
                                                ? pinkGradient
                                                : disableGradient,
                                      ),
                                      child: Obx(() {
                                        return Text(
                                          "Week",
                                          style: StyleUtility
                                              .soraRegularWhiteTextStyle
                                              .copyWith(
                                                  fontSize: 14.sp,
                                                  fontWeight: FontWeight.w600,
                                                  color: controller.tabSelected
                                                              .value ==
                                                          ActivityTab.week
                                                      ? ColorUtility.whiteColor
                                                      : ColorUtility
                                                          .colorDBDBDB), // Non-selected text style
                                        );
                                      }),
                                    ),
                                  ),
                                ),
                                SizedBox(
                                  width: 10.w,
                                ),
                                Expanded(
                                  child: GestureDetector(
                                    onTap: () async {
                                      await controller
                                          .onClickTab(ActivityTab.month);
                                    },
                                    child: Container(
                                      padding: EdgeInsets.all(8.w),
                                      alignment: Alignment.center,
                                      decoration: BoxDecoration(
                                        borderRadius:
                                            BorderRadius.circular(12.0),
                                        gradient:
                                            controller.tabSelected.value ==
                                                    ActivityTab.month
                                                ? pinkGradient
                                                : disableGradient,
                                      ),
                                      child: Text(
                                        "Month",
                                        style: StyleUtility
                                            .soraRegularWhiteTextStyle
                                            .copyWith(
                                                fontSize: 14.sp,
                                                fontWeight: FontWeight.w600,
                                                color: controller.tabSelected
                                                            .value ==
                                                        ActivityTab.month
                                                    ? ColorUtility.whiteColor
                                                    : ColorUtility
                                                        .colorDBDBDB), // Non-selected text style
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(
                            height: 32.h,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Column(
                                  children: [
                                    // Row(
                                    //   mainAxisAlignment:
                                    //       MainAxisAlignment.spaceBetween,
                                    //   children: [
                                    //     Row(
                                    //       children: [
                                    //         SizedBox(
                                    //             height: 24.h,
                                    //             width: 24.w,
                                    //             child: Image.asset(
                                    //                 ImageUtility.stepIcon)),
                                    //         SizedBox(width: 8.w),
                                    //         Text(
                                    //           "Steps",
                                    //           style: StyleUtility
                                    //               .soraRegularDBDBDBTextStyle
                                    //               .copyWith(fontSize: 14.sp),
                                    //         )
                                    //       ],
                                    //     ),
                                    //     Text(
                                    //       "${controller.activityWeekMonthModel.value.totalSteps} Steps",
                                    //       style: StyleUtility
                                    //           .soraRegularE8E8E8TextStyle
                                    //           .copyWith(
                                    //               color:
                                    //                   ColorUtility.colorE8E8E8,
                                    //               fontWeight: FontWeight.w600,
                                    //               fontSize: 18.sp),
                                    //     ),
                                    //   ],
                                    // ),

                                    ActivityDataWidget(
                                      boldText: true,
                                      image: ImageUtility.stepIcon,
                                      title: 'Steps',
                                      subTitle:
                                          "${controller.activityWeekMonthModel.value.totalSteps} Steps",
                                    ),

                                    SizedBox(
                                      height: 8.h,
                                    ),
                                    // Row(
                                    //   mainAxisAlignment:
                                    //       MainAxisAlignment.spaceBetween,
                                    //   children: [
                                    //     Row(
                                    //       children: [
                                    //         SizedBox(
                                    //             height: 24.h,
                                    //             width: 24.w,
                                    //             child: Image.asset(
                                    //                 ImageUtility.goalIcon)),
                                    //         SizedBox(width: 8.w),
                                    //         Text(
                                    //           "Daily Goal",
                                    //           style: StyleUtility
                                    //               .soraRegularDBDBDBTextStyle
                                    //               .copyWith(fontSize: 14.sp),
                                    //         )
                                    //       ],
                                    //     ),
                                    //     Text(
                                    //       "${controller.activityWeekMonthModel.value.totalGoal} Steps",
                                    //       style: StyleUtility
                                    //           .soraRegularE8E8E8TextStyle
                                    //           .copyWith(fontSize: 14.sp),
                                    //     )
                                    //   ],
                                    // ),
                                    ActivityDataWidget(
                                      image: ImageUtility.goalIcon,
                                      title: 'Daily Goal',
                                      subTitle:
                                          "${controller.activityWeekMonthModel.value.totalGoal} Steps",
                                    ),

                                    SizedBox(
                                      height: 8.h,
                                    ),
                                    // Row(
                                    //   mainAxisAlignment:
                                    //       MainAxisAlignment.spaceBetween,
                                    //   children: [
                                    //     Row(
                                    //       children: [
                                    //         SizedBox(
                                    //             height: 24.h,
                                    //             width: 24.w,
                                    //             child: Image.asset(
                                    //                 ImageUtility.calenderIcon)),
                                    //         SizedBox(width: 8.w),
                                    //         Text(
                                    //           "Date",
                                    //           style: StyleUtility
                                    //               .soraRegularDBDBDBTextStyle
                                    //               .copyWith(fontSize: 14.sp),
                                    //         ),
                                    //       ],
                                    //     ),
                                    //     Text(
                                    //       // "25-March-2025",
                                    //       CommonMethod.getDate(DateTime.now()),
                                    //       style: StyleUtility
                                    //           .soraRegularE8E8E8TextStyle
                                    //           .copyWith(fontSize: 14.sp),
                                    //     )
                                    //   ],
                                    // ),

                                    ActivityDataWidget(
                                      image: ImageUtility.calenderIcon,
                                      title: 'Date',
                                      subTitle:
                                          CommonMethod.getDate(DateTime.now()),
                                    ),
                                    SizedBox(
                                      height: 8.h,
                                    ),
                                    // Row(
                                    //   mainAxisAlignment:
                                    //       MainAxisAlignment.spaceBetween,
                                    //   children: [
                                    //     Row(
                                    //       children: [
                                    //         SizedBox(
                                    //             height: 24.h,
                                    //             width: 24.w,
                                    //             child: Image.asset(ImageUtility
                                    //                 .avgDistanceIcon)),
                                    //         SizedBox(width: 8.w),
                                    //         Text(
                                    //           "Avg Daily Distance",
                                    //           style: StyleUtility
                                    //               .soraRegularDBDBDBTextStyle
                                    //               .copyWith(fontSize: 14.sp),
                                    //         ),
                                    //       ],
                                    //     ),
                                    //     Text(
                                    //       "${controller.activityWeekMonthModel.value.distanceAvrage} KM",
                                    //       style: StyleUtility
                                    //           .soraRegularE8E8E8TextStyle
                                    //           .copyWith(fontSize: 14.sp),
                                    //     )
                                    //   ],
                                    // ),
                                    ActivityDataWidget(
                                      image: ImageUtility.avgDistanceIcon,
                                      title: 'Avg Daily Distance',
                                      subTitle:
                                          "${controller.activityWeekMonthModel.value.distanceAvrage} KM",
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          barChart(controller),
                        ],
                      ),
                    ))
                  ]))
                ]))));
  }
}

class ActivityDataWidget extends StatelessWidget {
  final String title;
  final String image;
  final String subTitle;
  final bool? boldText;
  const ActivityDataWidget(
      {super.key,
      required this.title,
      required this.image,
      required this.subTitle,
      this.boldText});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            SizedBox(height: 24.h, width: 24.w, child: Image.asset(image)),
            SizedBox(width: 8.w),
            Text(
              // "Avg Daily Distance",
              title,
              style: StyleUtility.soraRegularDBDBDBTextStyle.copyWith(
                fontSize: 14.sp,
              ),
            ),
          ],
        ),
        Text(
          // "${controller.activityWeekMonthModel.value.distanceAvrage} KM",
          subTitle,
          style: StyleUtility.soraRegularE8E8E8TextStyle.copyWith(
              fontSize: boldText == true ? 18.sp : 14.sp,
              fontWeight: boldText == true ? FontWeight.w600 : FontWeight.w400),
        )
      ],
    );
  }
}
