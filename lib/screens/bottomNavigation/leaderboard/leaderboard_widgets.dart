// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/models/leaderboard_model.dart';
import 'package:step_app/screens/bottomNavigation/leaderboard/leaderboard_controller.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/image_utility.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/utilities/text_size_utility.dart';
import 'package:step_app/widgets/no_data_found.dart';

Widget leaderBoardList(LeaderBoardController controller) {
  return Expanded(
      child: Obx(() => controller.isLoading.value
          ? circleProgressIndCustom()
          : controller.leaderboardList.isEmpty
              ? noDataFound(text: 'No Data')
              : ListView.builder(
                  itemCount: controller.leaderboardList.length,
                  shrinkWrap: true,
                  itemBuilder: (context, i) {
                    LeaderBoardModel leaderBoardModel =
                        controller.leaderboardList[i];
                    return Container(
                      width: getWidth(),
                      margin: EdgeInsets.only(bottom: 12.h),
                      padding: EdgeInsets.all(10),
                      decoration: BoxDecoration(
                          color: ColorUtility.bgColor,
                          border: borderCustom(),
                          borderRadius: borderRadiuscircular(
                              TextSizeUtility.itemBorderRadius12)),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            width: getWidth(0.13),
                            padding: EdgeInsets.only(left: 10.w),
                            child: Text(
                              "${i + 1}",
                              style: StyleUtility.ts16white400SoroFBF8FF
                                  .copyWith(height: 2.4),
                            ),
                          ),
                          Expanded(
                            child: Row(
                              children: [
                                ClipRRect(
                                  borderRadius: borderRadiuscircular(10.r),
                                  child: Container(
                                    width: 50.h,
                                    height: 50.h,
                                    decoration: BoxDecoration(
                                      border: borderCustom(),
                                      borderRadius: borderRadiuscircular(10.r),
                                    ),
                                    child: InkWell(
                                      onTap: () {
                                        print(
                                            'aaaa--->${leaderBoardModel.profilePic}');
                                      },
                                      child: cachedNetworkImageCustom(
                                          leaderBoardModel.profilePic),
                                    ),
                                  ),
                                ),
                                sizedboxWidth(16.0),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        leaderBoardModel.name,
                                        overflow: TextOverflow.ellipsis,
                                        style: StyleUtility.headerTextStyle,
                                      ),
                                      Text(
                                        "${leaderBoardModel.totalSteps} Steps",
                                        style: StyleUtility.headerTextStyle,
                                      ),
                                    ],
                                  ),
                                )
                              ],
                            ),
                          ),
                          Container(
                            width: 50.h,
                            height: 50.h,
                            decoration: BoxDecoration(
                                // color: Colors.yellow,
                                borderRadius: borderRadiuscircular(10),
                                image: DecorationImage(
                                    image: AssetImage(ImageUtility.prize))),
                          ),
                        ],
                      ),
                    );
                  })));
}
