import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_image_stack/flutter_image_stack.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:getwidget/components/progress_bar/gf_progress_bar.dart';
import 'package:getwidget/types/gf_progress_type.dart';
import 'package:step_app/routes/app_routes.dart';
import 'package:step_app/screens/challenger_ground/challenger_ground_screen/challenger_ground_detail_screen/joined_challenger_detail_screen/joined_challenge_detail_controller.dart';
import 'package:step_app/screens/challenger_ground/challenger_ground_screen/challenger_ground_detail_screen/joined_challenger_detail_screen/leader_board_joined_challenge_widget/leader_board_joined_challenge_widget.dart';
import 'package:step_app/screens/challenger_ground/challenger_ground_screen/challenger_ground_detail_screen/joined_challenger_detail_screen/winning_joined_challenge_widget/winning_joined_challenge_widget.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/image_utility.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/widgets/appbars/common_appbar.dart';

class JoinedChallengeDetailScreen extends StatelessWidget {
  const JoinedChallengeDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: appbarOnlyTitleCenterBackgroundColorBlack("Joined",
            centerTitle: false, isBackBtnShow: true),
        body:
            GetBuilder<JoinedChallengeDetailController>(builder: (controller) {
          return SafeArea(
            child: Padding(
              padding: EdgeInsets.only(
                top: 16.h,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: EdgeInsets.only(left: 16.w, right: 16.w),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              width: 120.w,
                              padding: EdgeInsets.all(3.w),
                              decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  gradient: LinearGradient(
                                      colors:
                                          ColorUtility.borderColor30opacity)),
                              child: Container(
                                padding: EdgeInsets.all(3.w),
                                decoration: const BoxDecoration(
                                    shape: BoxShape.circle,
                                    gradient: LinearGradient(
                                        colors:
                                            ColorUtility.blueGradientColor)),
                                child: Container(
                                  padding: EdgeInsets.all(7.w),
                                  decoration: const BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: ColorUtility.colorFBF8FF),
                                  child: Column(
                                    children: [
                                      sizedboxheight(2.h),
                                      SizedBox(
                                        width: 26.w,
                                        child: Image.asset(
                                            ImageUtility.selectDashboardIcon),
                                      ),
                                      Text("140 MNT",
                                          style: StyleUtility
                                              .soraSemiBoldFBF8FFTextStyle
                                              .copyWith(
                                                  fontSize: 16.sp,
                                                  color: ColorUtility
                                                      .colorC8219C)),
                                      Text(
                                        "Rewards",
                                        style: StyleUtility.ts12white400Soro
                                            .copyWith(
                                                color:
                                                    ColorUtility.color2F3034),
                                      )
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            Expanded(
                              child: Padding(
                                padding: EdgeInsets.symmetric(horizontal: 20.w),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    sizedboxheight(5.h),
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          "Special",
                                          style: StyleUtility
                                              .soraRegularFFFFFTextStyle
                                              .copyWith(
                                                  fontSize: 10.sp,
                                                  color:
                                                      ColorUtility.color56E3FF),
                                        ),
                                        Text(
                                          "05-08-2024, 6:00 AM",
                                          style: StyleUtility
                                              .soraRegularFFFFFTextStyle
                                              .copyWith(
                                                  fontSize: 10.sp,
                                                  color:
                                                      ColorUtility.color999999),
                                        ),
                                      ],
                                    ),
                                    sizedboxheight(4.h),
                                    Text(
                                      "1 Day, 10km Marathon",
                                      style:
                                          StyleUtility.ts16white700SoroFBF8FF,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                    sizedboxheight(7.0),
                                    Text(
                                      "Rajwada to Bangali Square",
                                      style: StyleUtility
                                          .soraRegularFFFFFTextStyle
                                          .copyWith(fontSize: 10.sp),
                                      textAlign: TextAlign.start,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                    sizedboxheight(3.h),
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        GFProgressBar(
                                          margin: const EdgeInsets.all(2.0),
                                          percentage: 0.0,
                                          // provider.valueForHorizontalProgress,
                                          fromRightToLeft: false,
                                          lineHeight: 7.0,
                                          onProgressChanged: (val) {},
                                          type: GFProgressType.linear,
                                          backgroundColor: Colors.white,
                                          linearGradient: const LinearGradient(
                                            colors:
                                                ColorUtility.blueGradientColor,
                                          ),
                                        ),
                                        sizedboxheight(2.h),
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Text(
                                              "10000 Spots",
                                              style: StyleUtility
                                                  .ts12white400Soro
                                                  .copyWith(
                                                      fontSize: 10.sp,
                                                      color: ColorUtility
                                                          .colorFBF8FF),
                                            ),
                                            Text("70,000 Steps",
                                                style: StyleUtility
                                                    .soraBoldFFFFFTextStyle
                                                    .copyWith(fontSize: 10.sp)),
                                          ],
                                        )
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            )
                          ],
                        ),
                        sizedboxheight(7.h),
                        Padding(
                          padding: EdgeInsets.all(8.w),
                          child: Row(
                            children: [
                              sizedboxWidth(10.w),
                              FlutterImageStack(
                                imageSource: ImageSource.asset,
                                itemBorderColor: ColorUtility.colorFBF8FF,
                                imageList: controller.participantsAvatars,
                                // showTotalCount: true,
                                totalCount: 4,
                                itemRadius: 25.r, // Radius of each images
                                itemCount: controller.participantsAvatars
                                    .length, // Maximum number of images to be shown in stack
                                itemBorderWidth:
                                    0.49, // Border width around the images
                              ),
                              sizedboxWidth(35.w),
                              Expanded(
                                child: Text(
                                  "20 people Joined this challenge",
                                  style: StyleUtility.ts12white400Soro.copyWith(
                                      color: ColorUtility.color56E3FF),
                                ),
                              )
                            ],
                          ),
                        ),
                        sizedboxheight(15.h),
                        Text(
                          "Description",
                          style: StyleUtility.soraSemiBoldFBF8FFTextStyle
                              .copyWith(fontSize: 16.sp),
                        ),
                        sizedboxheight(8.h),
                        Text(
                          "Join the Marathon and complete the 14,080 Steps goal.",
                          style: StyleUtility.ts14gery400Soro99999,
                        ),
                        sizedboxheight(10.h),
                        Divider(
                          color: ColorUtility.colorD9D9D9.withOpacity(0.20),
                        ),
                      ],
                    ),
                  ),
                  sizedboxheight(5.h),
                  Padding(
                    padding: EdgeInsets.only(left: 16.w, right: 16.w),
                    child: Row(
                      children: [
                        Expanded(
                          child: InkWell(
                            onTap: () {
                              controller.selectBtn = 1;
                              controller.update();
                            },
                            child: Container(
                              alignment: Alignment.center,
                              height: 32.h,
                              decoration: BoxDecoration(
                                  gradient: controller.selectBtn == 1
                                      ? const LinearGradient(
                                          colors:
                                              ColorUtility.blueGradientColor)
                                      : LinearGradient(
                                          colors: ColorUtility
                                              .borderButtonColor10opacity),
                                  borderRadius: BorderRadius.circular(4.w)),
                              child: Text(
                                "Leaderboard",
                                style: StyleUtility.soraRegularFFFFFTextStyle
                                    .copyWith(
                                        fontSize: 13.sp,
                                        color: ColorUtility.colorFFFFF),
                              ),
                            ),
                          ),
                        ),
                        sizedboxWidth(10.w),
                        Expanded(
                          child: InkWell(
                            onTap: () {
                              controller.selectBtn = 2;
                              controller.update();
                            },
                            child: Container(
                              alignment: Alignment.center,
                              height: 32.h,
                              decoration: BoxDecoration(
                                  gradient: controller.selectBtn == 2
                                      ? const LinearGradient(
                                          colors:
                                              ColorUtility.blueGradientColor)
                                      : LinearGradient(
                                          colors: ColorUtility
                                              .borderButtonColor10opacity),
                                  borderRadius: BorderRadius.circular(4.w)),
                              child: Text(
                                "Winning",
                                style: StyleUtility.soraRegularFFFFFTextStyle
                                    .copyWith(
                                        fontSize: 13.sp,
                                        color: ColorUtility.colorFFFFF),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  sizedboxheight(10.h),
                  Expanded(
                    child: controller.selectBtn == 1
                        ? const LeaderBoardJoinedChallengeScreen()
                        : controller.selectBtn == 2
                            ? const WinningJoinedChallengeScreen()
                            : Container(),
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16.w),
                    child:
                        // ******** Without Team Join than refer btn call

                        // Container(
                        //   alignment: Alignment.center,
                        //   height: 38.h,
                        //   decoration: BoxDecoration(
                        //       borderRadius: BorderRadius.circular(8.r),
                        //       gradient: const LinearGradient(
                        //           colors: ColorUtility.blueGradientColor)),
                        //   child: Row(
                        //     mainAxisAlignment: MainAxisAlignment.center,
                        //     children: [
                        //       Text(
                        //         "Refer a Friend & Win Challenge",
                        //         style: StyleUtility.soraSemiBoldFBF8FFTextStyle
                        //             .copyWith(fontSize: 16.sp),
                        //       ),
                        //       sizedboxWidth(10.w),
                        //       Image.asset(
                        //         ImageUtility.shareIcon,
                        //         width: 20.w,
                        //       )
                        //     ],
                        //   ),
                        // ),

                        // ******** With Team Join than View Team btn call

                        GestureDetector(
                      onTap: () {
                        Routes.viewTeamPerformanceScreen();
                      },
                      child: Container(
                        alignment: Alignment.center,
                        height: 38.h,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8.r),
                            color: ColorUtility.color20CA3B),
                        child: Text(
                          "View team performance",
                          style: StyleUtility.soraSemiBoldFBF8FFTextStyle
                              .copyWith(
                                  fontSize: 16.sp,
                                  color: ColorUtility.color0D0D0E),
                        ),
                      ),
                    ),
                  )
                ],
              ),
            ),
          );
        }));
  }
}
