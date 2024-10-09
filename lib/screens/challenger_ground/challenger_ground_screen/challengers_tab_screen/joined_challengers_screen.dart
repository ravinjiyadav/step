import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_image_stack/flutter_image_stack.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_state_manager/src/simple/get_state.dart';
import 'package:getwidget/components/progress_bar/gf_progress_bar.dart';
import 'package:getwidget/types/gf_progress_type.dart';
import 'package:step_app/routes/app_routes.dart';
import 'package:step_app/screens/challenger_ground/challenger_ground_screen/challenger_ground_controller.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/image_utility.dart';
import 'package:step_app/utilities/style_utility.dart';

class JoinedChallengesScreen extends StatelessWidget {
  const JoinedChallengesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: GetBuilder<ChallengerGroundController>(builder: (controller) {
      return ListView.builder(
          shrinkWrap: true,
          itemCount: 10,
          padding: EdgeInsets.only(top: 12.h),
          itemBuilder: (context, i) {
            return Column(
              children: [
                InkWell(
                  onTap: () {
                    Routes.joinedChallengeDetailScreen();
                  },
                  child: Container(
                      margin: EdgeInsets.all(5.w),
                      decoration: BoxDecoration(
                          color: ColorUtility.color2F3034,
                          borderRadius: BorderRadius.circular(12.0),
                          border: Border.all(
                              width: 0.5, color: ColorUtility.color999999)),
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Align(
                                alignment: Alignment.centerLeft,
                                child: Container(
                                  height: 18.h,
                                  width: 110.w,
                                  alignment: Alignment.center,
                                  decoration: BoxDecoration(
                                      borderRadius: BorderRadius.only(
                                        topLeft: Radius.circular(12.w),
                                        bottomRight: Radius.circular(12.w),
                                      ),
                                      color: ColorUtility.color7D246F),
                                  child: Text(
                                    "10MNT Entry Fee",
                                    style: StyleUtility
                                        .soraSemiBoldFBF8FFTextStyle
                                        .copyWith(
                                      fontSize: 9.sp,
                                    ),
                                  ),
                                ),
                              ),
                              Align(
                                alignment: Alignment.centerRight,
                                child: Container(
                                  height: 18.h,
                                  width: 60.w,
                                  alignment: Alignment.center,
                                  decoration: BoxDecoration(
                                      borderRadius: BorderRadius.only(
                                        topRight: Radius.circular(10.w),
                                        bottomLeft: Radius.circular(12.w),
                                      ),
                                      color: ColorUtility.color20CA3B),
                                  child: Text(
                                    "Joined",
                                    style: StyleUtility
                                        .soraRegularFFFFFTextStyle
                                        .copyWith(
                                            fontSize: 10.sp,
                                            color: ColorUtility.color0D0D0E),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          sizedboxheight(5.h),
                          Padding(
                            padding: EdgeInsets.only(left: 8.w),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  width: 120.w,
                                  padding: EdgeInsets.all(3.w),
                                  decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      gradient: LinearGradient(
                                          colors: ColorUtility
                                              .borderColor30opacity)),
                                  child: Container(
                                    padding: EdgeInsets.all(3.w),
                                    decoration: const BoxDecoration(
                                        shape: BoxShape.circle,
                                        gradient: LinearGradient(
                                            colors: ColorUtility
                                                .blueGradientColor)),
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
                                            child: Image.asset(ImageUtility
                                                .selectDashboardIcon),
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
                                                    color: ColorUtility
                                                        .color2F3034),
                                          )
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                                Expanded(
                                  child: Padding(
                                    padding:
                                        EdgeInsets.symmetric(horizontal: 20.w),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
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
                                                      color: ColorUtility
                                                          .color56E3FF),
                                            ),
                                          ],
                                        ),
                                        Row(
                                          children: [
                                            Text(
                                              "05-08-2024",
                                              style: StyleUtility
                                                  .soraRegularFFFFFTextStyle
                                                  .copyWith(
                                                      fontSize: 10.sp,
                                                      color: ColorUtility
                                                          .color999999),
                                            ),
                                            Text(
                                              " TO ",
                                              style: StyleUtility
                                                  .soraRegularFFFFFTextStyle
                                                  .copyWith(
                                                fontSize: 10.sp,
                                              ),
                                            ),
                                            Text(
                                              "20-08-2024",
                                              style: StyleUtility
                                                  .soraRegularFFFFFTextStyle
                                                  .copyWith(
                                                      fontSize: 10.sp,
                                                      color: ColorUtility
                                                          .color999999),
                                            ),
                                          ],
                                        ),
                                        sizedboxheight(4.0),
                                        Text(
                                          "1 Day, 10km Marathon",
                                          style: StyleUtility
                                              .ts16white700SoroFBF8FF,
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                        sizedboxheight(4.0),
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
                                              percentage: 0.2,
                                              // provider.valueForHorizontalProgress,
                                              fromRightToLeft: false,
                                              lineHeight: 7.0,
                                              onProgressChanged: (val) {},
                                              // radius: 120,
                                              type: GFProgressType.linear,
                                              backgroundColor: Colors.white,
                                              linearGradient:
                                                  const LinearGradient(
                                                colors: ColorUtility
                                                    .blueGradientColor,
                                              ),
                                            ),
                                            sizedboxheight(10.h),
                                            Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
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
                                                        .copyWith(
                                                            fontSize: 10.sp)),
                                              ],
                                            )
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.all(8.w),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
                                    style: StyleUtility.ts12white400Soro
                                        .copyWith(
                                            color: ColorUtility.color56E3FF),
                                  ),
                                )
                              ],
                            ),
                          )
                        ],
                      )),
                ),
                sizedboxheight(7.h)
              ],
            );
          });
    }));
  }
}
