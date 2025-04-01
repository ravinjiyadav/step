// // ignore_for_file: prefer_const_constructors, prefer_interpolation_to_compose_strings
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:get/get.dart';
// import 'package:step_app/screens/bottomNavigation/activities/activities_controller.dart';
// import 'package:step_app/screens/bottomNavigation/activities/fl_bar_column_chart_widget.dart';
// import 'package:step_app/utilities/color_utility.dart';
// import 'package:step_app/utilities/const_funtions.dart';
// import 'package:step_app/utilities/enum.dart';
// import 'package:step_app/utilities/style_utility.dart';

// Widget dailyStepsDetails(ActivitiesController controller) {
//   return Obx(() => InkWell(
//         onTap: () async {},
//         child: Column(
//           children: [
//             Align(
//               alignment: Alignment.center,
//               child: Text(
//                 "${controller.activityWeekMonthModel.value.totalSteps} Steps",
//                 style: StyleUtility.ts24white400SoroFBF8FF.copyWith(
//                   color: ColorUtility.colorE8E8E8,
//                 ),
//               ),
//             ),
//             sizedboxheight(10.h),
//             Text(
//               "Burned ~ ${controller.activityWeekMonthModel.value.calloryBurn} Cal",
//               style: StyleUtility.ts14white400Soro.copyWith(
//                 color: ColorUtility.color999999,
//               ),
//             ),
//             sizedboxheight(10.h),
//             Text(
//               "Goal : ${controller.activityWeekMonthModel.value.totalGoal} Steps/day",
//               style: StyleUtility.ts14white400Soro.copyWith(
//                 color: ColorUtility.color999999,
//               ),
//             ),
//           ],
//         ),
//       ));
// }

// Widget tabRowactivity(ActivitiesController controller) {
//   return Row(
//     children: [
//       // Expanded(
//       //   child: GestureDetector(
//       //     onTap: () async {
//       //       await controller.onClickTab(ActivityTab.everyday);
//       //     },
//       //     child: Container(
//       //       padding: EdgeInsets.all(8.0),
//       //       alignment: Alignment.center,
//       //       decoration: BoxDecoration(
//       //         borderRadius: BorderRadius.circular(4.0),
//       //         color: controller.tabSelected.value == ActivityTab.everyday
//       //             ? ColorUtility.colorFBF8FF // Selected color
//       //             : ColorUtility.color999999
//       //                  .withValues(alpha:0.10), // Non-selected color
//       //       ),
//       //       child: Text(
//       //         "Every day",
//       //         style: controller.tabSelected.value == ActivityTab.everyday
//       //             ? StyleUtility.soraRegularWhiteTextStyle.copyWith(
//       //                 color: ColorUtility.color0D0D0E) // Selected text style
//       //             : StyleUtility.soraRegularWhiteTextStyle.copyWith(
//       //                 color:
//       //                     ColorUtility.colorDBDBDB), // Non-selected text style
//       //       ),
//       //     ),
//       //   ),
//       // ),
//       // SizedBox(
//       //   width: 10.w,
//       // ),
//       Expanded(
//         child: GestureDetector(
//           onTap: () async {
//             await controller.onClickTab(ActivityTab.week);
//           },
//           child: Container(
//             padding: EdgeInsets.all(8.0),
//             alignment: Alignment.center,
//             decoration: BoxDecoration(
//               borderRadius: BorderRadius.circular(4.0),
//               gradient: controller.tabSelected.value == ActivityTab.week
//                   ? gradient
//                   : gradient1,
//               // color: controller.tabSelected.value == ActivityTab.week
//               //     ? ColorUtility.colorFBF8FF // Selected color
//               //     : ColorUtility.color999999
//               //          .withValues(alpha:0.10), // Non-selected color
//             ),
//             child: Obx(() {
//               return Text(
//                 // 'Current Week: ${controller.weekOfMonth}',

//                 "Week",
//                 style: StyleUtility.soraRegularWhiteTextStyle.copyWith(
//                     fontSize: 14.sp,
//                     fontWeight: FontWeight.w600,
//                     color: controller.tabSelected.value == ActivityTab.week
//                         ? ColorUtility.whiteColor
//                         : ColorUtility.colorDBDBDB
//                              .withValues(alpha:0.9)), // Non-selected text style
//               );
//             }),
//           ),
//         ),
//       ),
//       SizedBox(
//         width: 10.w,
//       ),
//       Expanded(
//         child: GestureDetector(
//           onTap: () async {
//             await controller.onClickTab(ActivityTab.month);
//           },
//           child: Container(
//             // height: 32.h,
//             padding: EdgeInsets.all(8.0),
//             alignment: Alignment.center,
//             decoration: BoxDecoration(
//               borderRadius: BorderRadius.circular(4.0),
//               gradient: controller.tabSelected.value == ActivityTab.month
//                   ? gradient
//                   : gradient1,
//               // color: controller.tabSelected.value == ActivityTab.month
//               //     ? ColorUtility.colorFBF8FF // Selected color
//               //     : ColorUtility.color999999
//               //          .withValues(alpha:0.10), // Non-selected color
//             ),
//             child: Text(
//               "Month",

//               style: StyleUtility.soraRegularWhiteTextStyle.copyWith(
//                   fontSize: 14.sp,
//                   fontWeight: FontWeight.w600,
//                   color: controller.tabSelected.value == ActivityTab.month
//                       ? ColorUtility.whiteColor
//                       : ColorUtility.colorDBDBDB
//                            .withValues(alpha:0.9)), // Non-selected text style
//             ),
//           ),
//         ),
//       ),
//     ],
//   );
// }

// Widget barChart(ActivitiesController controller) {
//   String dailyMonthly =
//       controller.tabSelected.value == ActivityTab.month ? "Monthly" : "Daily";
//   return Container(
//       width: getWidth(),
//       // height: getHeight(0.5),
//       padding: EdgeInsets.all(16.h),
//       decoration: BoxDecoration(
//           borderRadius: BorderRadius.circular(16.0),
//           gradient: LinearGradient(colors: ColorUtility.borderButtonColor)),
//       child: Column(
//         // crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           flBarColumnChartWidget(controller),
//           sizedboxheight(10),
//           Obx(
//             () {
//               return Text(
//                 controller.tabSelected.value == ActivityTab.week
//                     ? "Week Count : ${controller.weekOfYear}"
//                     : "Year : ${controller.currentYear.year}",
//                 style: StyleUtility.ts12white400Soro
//                     .copyWith(color: ColorUtility.color999999, fontSize: 10.sp),
//               );
//             },
//           ),
//           // sizedboxheight(10),
//           Divider(
//             color: ColorUtility.color999999 .withValues(alpha:0.20),
//           ),
//           sizedboxheight(10),
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//             children: [
//               dailyStepsChartDetails("Avg $dailyMonthly Steps",
//                   controller.activityWeekMonthModel.value.stepsAvrage, "Steps"),
//               dailyStepsChartDetails(
//                   "Avg $dailyMonthly Distance",
//                   "~${controller.activityWeekMonthModel.value.distanceAvrage}",
//                   "KM"),
//               dailyStepsChartDetails(
//                   "Distance",
//                   "~${controller.activityWeekMonthModel.value.distanceTotal}",
//                   "KM")
//             ],
//           )
//         ],
//       ));
// }

// Widget dailyStepsChartDetails(String titile, String value, String subText) {
//   return Column(
//     children: [
//       Text(
//         titile,
//         style: StyleUtility.ts12white400Soro
//             .copyWith(color: ColorUtility.color999999, fontSize: 10.sp),
//       ),
//       Align(
//         alignment: Alignment.center,
//         child: Text(
//           value,
//           style: StyleUtility.ts14white400Soro.copyWith(
//             color: ColorUtility.colorE8E8E8,
//           ),
//         ),
//       ),
//       Text(
//         subText,
//         style: StyleUtility.ts14white400Soro.copyWith(
//           color: ColorUtility.colorE8E8E8,
//           fontSize: 10.sp,
//         ),
//       ),
//     ],
//   );
// }

// Widget highestRecordList(ActivitiesController controller) {
//   return Obx(() => Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text(
//             controller.tabSelected.value == ActivityTab.week
//                 ? "Highest single week record"
//                 : "Highest single month record",
//             style: StyleUtility.ts12white400Soro
//                 .copyWith(color: ColorUtility.color999999),
//           ),
//           sizedboxheight(15),
//           staticsDetailWidget(
//               controller.activityWeekMonthModel.value.dayWithMaxSteps),
//           sizedboxheight(15),
//           staticsDetailWidget(
//               controller.activityWeekMonthModel.value.hourFromMin),
//           sizedboxheight(15),
//           staticsDetailWidget(
//               "${controller.activityWeekMonthModel.value.maxSteps} Steps"),
//         ],
//       ));
// }

// Widget staticsDetailWidget(String text) {
//   return Container(
//     width: getWidth(),
//     padding: EdgeInsets.all(16.h),
//     margin: EdgeInsets.only(bottom: 10.h),
//     decoration: BoxDecoration(
//         gradient: LinearGradient(colors: ColorUtility.borderButtonColor),
//         borderRadius: borderRadiuscircular(10.r)),
//     child: Text(
//       text,
//       style: StyleUtility.ts14white400Soro
//           .copyWith(color: ColorUtility.colorFBF8FF),
//     ),
//   );
// }

/////
//********************************************************   Modification Phase 3 In Activity Screen *********************************************************************/

// ignore_for_file: prefer_const_constructors, prefer_interpolation_to_compose_strings
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/screens/bottomNavigation/activities/activities_controller.dart';
import 'package:step_app/screens/bottomNavigation/activities/fl_bar_column_chart_widget.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/enum.dart';
import 'package:step_app/utilities/image_utility.dart';
import 'package:step_app/utilities/style_utility.dart';

Widget dailyStepsDetails(ActivitiesController controller) {
  return Obx(() => InkWell(
        onTap: () async {},
        child: Column(
          children: [
            Align(
              alignment: Alignment.center,
              child: Text(
                "${controller.activityWeekMonthModel.value.totalSteps} Steps",
                style: StyleUtility.ts24white400SoroFBF8FF.copyWith(
                  color: ColorUtility.colorE8E8E8,
                ),
              ),
            ),
            sizedboxheight(10.h),
            Text(
              "Burned ~ ${controller.activityWeekMonthModel.value.calloryBurn} Cal",
              style: StyleUtility.ts14white400Soro.copyWith(
                color: ColorUtility.color999999,
              ),
            ),
            sizedboxheight(10.h),
            Text(
              "Goal : ${controller.activityWeekMonthModel.value.totalGoal} Steps/day",
              style: StyleUtility.ts14white400Soro.copyWith(
                color: ColorUtility.color999999,
              ),
            ),
          ],
        ),
      ));
}

Widget tabRowactivity(ActivitiesController controller) {
  return Row(
    children: [
      // Expanded(
      //   child: GestureDetector(
      //     onTap: () async {
      //       await controller.onClickTab(ActivityTab.everyday);
      //     },
      //     child: Container(
      //       padding: EdgeInsets.all(8.0),
      //       alignment: Alignment.center,
      //       decoration: BoxDecoration(
      //         borderRadius: BorderRadius.circular(4.0),
      //         color: controller.tabSelected.value == ActivityTab.everyday
      //             ? ColorUtility.colorFBF8FF // Selected color
      //             : ColorUtility.color999999
      //                  .withValues(alpha:0.10), // Non-selected color
      //       ),
      //       child: Text(
      //         "Every day",
      //         style: controller.tabSelected.value == ActivityTab.everyday
      //             ? StyleUtility.soraRegularWhiteTextStyle.copyWith(
      //                 color: ColorUtility.color0D0D0E) // Selected text style
      //             : StyleUtility.soraRegularWhiteTextStyle.copyWith(
      //                 color:
      //                     ColorUtility.colorDBDBDB), // Non-selected text style
      //       ),
      //     ),
      //   ),
      // ),
      // SizedBox(
      //   width: 10.w,
      // ),
      Expanded(
        child: GestureDetector(
          onTap: () async {
            await controller.onClickTab(ActivityTab.week);
          },
          child: Container(
            padding: EdgeInsets.all(8.0),
            alignment: Alignment.center,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(4.0),
              gradient: controller.tabSelected.value == ActivityTab.week
                  ? gradient
                  : gradient1,
              // color: controller.tabSelected.value == ActivityTab.week
              //     ? ColorUtility.colorFBF8FF // Selected color
              //     : ColorUtility.color999999
              //          .withValues(alpha:0.10), // Non-selected color
            ),
            child: Obx(() {
              return Text(
                // 'Current Week: ${controller.weekOfMonth}',

                "Week",
                style: StyleUtility.soraRegularWhiteTextStyle.copyWith(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w600,
                    color: controller.tabSelected.value == ActivityTab.week
                        ? ColorUtility.whiteColor
                        : ColorUtility.colorDBDBDB
                            .withValues(alpha: 0.9)), // Non-selected text style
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
            await controller.onClickTab(ActivityTab.month);
          },
          child: Container(
            // height: 32.h,
            padding: EdgeInsets.all(8.0),
            alignment: Alignment.center,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(4.0),
              gradient: controller.tabSelected.value == ActivityTab.month
                  ? gradient
                  : gradient1,
              // color: controller.tabSelected.value == ActivityTab.month
              //     ? ColorUtility.colorFBF8FF // Selected color
              //     : ColorUtility.color999999
              //          .withValues(alpha:0.10), // Non-selected color
            ),
            child: Text(
              "Month",

              style: StyleUtility.soraRegularWhiteTextStyle.copyWith(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w600,
                  color: controller.tabSelected.value == ActivityTab.month
                      ? ColorUtility.whiteColor
                      : ColorUtility.colorDBDBDB
                          .withValues(alpha: 0.9)), // Non-selected text style
            ),
          ),
        ),
      ),
    ],
  );
}

Widget barChart(ActivitiesController controller) {
  String dailyMonthly =
      controller.tabSelected.value == ActivityTab.month ? "Monthly" : "Daily";
  return Column(
    // crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      flBarColumnChartWidget(controller),
      sizedboxheight(10),
      Obx(
        () {
          return Text(
            controller.tabSelected.value == ActivityTab.week
                ? "Week Count : ${controller.weekOfYear}"
                : "Year : ${controller.currentYear.year}",
            style: StyleUtility.ts12white400Soro
                .copyWith(color: ColorUtility.color999999, fontSize: 10.sp),
          );
        },
      ),
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          dailyStepsChartDetails(
            ImageUtility.circleStepIcon,
            // "Avg $dailyMonthly Steps",
            "Avg $dailyMonthly Steps",
            "${controller.activityWeekMonthModel.value.stepsAvrage} Steps",
          ),
          dailyStepsChartDetails(
            ImageUtility.distanceIcon,
            "Avg $dailyMonthly \nDistance",
            "~${controller.activityWeekMonthModel.value.distanceAvrage}KM",
          ),
          dailyStepsChartDetails(
            ImageUtility.caloriIcon,
            "Distance",
            "~${controller.activityWeekMonthModel.value.distanceTotal}KM",
          )
        ],
      )
    ],
  );
}

Widget dailyStepsChartDetails(String image, String titile, String value) {
  return Container(
    height: 120.h,
    width: 110.w,
    padding: EdgeInsets.all(10.0),
    decoration: BoxDecoration(
        image: DecorationImage(
            image: ExactAssetImage(ImageUtility.stakingImg),
            fit: BoxFit.contain)),
    child: Column(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        SizedBox(
          height: 1.0,
        ),
        SizedBox(
          height: 36.h,
          width: 36.w,
          child: Image.asset(image),
        ),
        Text(
          titile,
          style: StyleUtility.ts12white400Soro
              .copyWith(color: ColorUtility.color999999, fontSize: 10.sp),
        ),
        Text(
          value,
          textAlign: TextAlign.center,
          style: StyleUtility.ts14white400Soro.copyWith(
            color: ColorUtility.colorE8E8E8,
          ),
        ),
      ],
    ),
  );
}

Widget highestRecordList(ActivitiesController controller) {
  return Obx(() => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            controller.tabSelected.value == ActivityTab.week
                ? "Highest single week record"
                : "Highest single month record",
            style: StyleUtility.soraSemiBoldFFFFFTextStyle
                .copyWith(color: ColorUtility.colorE8E8E8, fontSize: 14.sp),
          ),
          sizedboxheight(15),
          staticsDetailWidget(
              controller.activityWeekMonthModel.value.dayWithMaxSteps),
          sizedboxheight(15),
          staticsDetailWidget(
              controller.activityWeekMonthModel.value.hourFromMin),
          sizedboxheight(15),
          staticsDetailWidget(
              "${controller.activityWeekMonthModel.value.maxSteps} Steps"),
        ],
      ));
}

Widget staticsDetailWidget(String text) {
  return Container(
    width: getWidth(),
    padding: EdgeInsets.all(16.h),
    margin: EdgeInsets.only(bottom: 10.h),
    decoration: BoxDecoration(
      color: ColorUtility.color181818,
        // gradient: LinearGradient(colors: ColorUtility.borderButtonColor),
        borderRadius: borderRadiuscircular(10.r)),
    child: Text(
      text,
      style: StyleUtility.ts14white400Soro
          .copyWith(color: ColorUtility.colorFBF8FF),
    ),
  );
}
