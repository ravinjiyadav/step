import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/screens/challenger_ground/challenger_ground_screen/challenger_ground_controller.dart';
import 'package:step_app/screens/challenger_ground/challenger_ground_screen/challengers_tab_screen/all_challengers_screen.dart';
import 'package:step_app/screens/challenger_ground/challenger_ground_screen/challengers_tab_screen/completed_challengers_screen.dart';
import 'package:step_app/screens/challenger_ground/challenger_ground_screen/challengers_tab_screen/joined_challengers_screen.dart';
import 'package:step_app/screens/challenger_ground/challenger_ground_screen/challengers_tab_screen/ongoing_challengers_screen.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/widgets/appbars/common_appbar.dart';

class ChallengerGroundScreen extends StatefulWidget {
  const ChallengerGroundScreen({super.key});
  @override
  State<ChallengerGroundScreen> createState() => _ChallengerGroundScreenState();
}

class _ChallengerGroundScreenState extends State<ChallengerGroundScreen>
    with SingleTickerProviderStateMixin {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: appbarLogoWithNotificationLeaderboardProfile(),
      body: GetBuilder<ChallengerGroundController>(
          builder: (controller) => SafeArea(
                child: Padding(
                  padding: EdgeInsets.all(8.w),
                  child: Column(
                    children: [
                      SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Container(
                          padding: EdgeInsets.all(8.w),
                          child: Row(
                            children: [
                              GestureDetector(
                                onTap: () {
                                  controller.selectedTabIndex = 0;
                                  controller.update();
                                },
                                child: Container(
                                  padding: EdgeInsets.all(8.w),
                                  width: 80.w,
                                  alignment: Alignment.center,
                                  decoration: BoxDecoration(
                                      color: controller.selectedTabIndex == 0
                                          ? ColorUtility.colorFBF8FF
                                          : ColorUtility.color999999
                                               .withValues(alpha:0.10),
                                      borderRadius: BorderRadius.circular(4.w)),
                                  child: Text(
                                    'All ',
                                    style: StyleUtility.ts12white400SoroFBF8FF
                                        .copyWith(
                                            color:
                                                controller.selectedTabIndex == 0
                                                    ? ColorUtility.color0D0D0E
                                                    : ColorUtility.colorDBDBDB),
                                  ),
                                ),
                              ),
                              SizedBox(width: 8.w),
                              GestureDetector(
                                onTap: () {
                                  controller.selectedTabIndex = 1;
                                  controller.update();
                                },
                                child: Container(
                                  padding: EdgeInsets.all(8.w),
                                  width: 85.w,
                                  alignment: Alignment.center,
                                  decoration: BoxDecoration(
                                      color: controller.selectedTabIndex == 1
                                          ? ColorUtility.colorFBF8FF
                                          : ColorUtility.color999999
                                               .withValues(alpha:0.10),
                                      borderRadius: BorderRadius.circular(4.w)),
                                  child: Text(
                                    'Ongoing',
                                    style: StyleUtility.ts12white400SoroFBF8FF
                                        .copyWith(
                                            color:
                                                controller.selectedTabIndex == 1
                                                    ? ColorUtility.color0D0D0E
                                                    : ColorUtility.colorDBDBDB),
                                  ),
                                ),
                              ),
                              SizedBox(width: 8.w),
                              GestureDetector(
                                onTap: () {
                                  controller.selectedTabIndex = 2;
                                  controller.update();
                                },
                                child: Container(
                                  padding: EdgeInsets.all(8.w),
                                  width: 80.w,
                                  alignment: Alignment.center,
                                  decoration: BoxDecoration(
                                      color: controller.selectedTabIndex == 2
                                          ? ColorUtility.colorFBF8FF
                                          : ColorUtility.color999999
                                               .withValues(alpha:0.10),
                                      borderRadius: BorderRadius.circular(4.w)),
                                  child: Text(
                                    'Joined',
                                    style: StyleUtility.ts12white400SoroFBF8FF
                                        .copyWith(
                                            color:
                                                controller.selectedTabIndex == 2
                                                    ? ColorUtility.color0D0D0E
                                                    : ColorUtility.colorDBDBDB),
                                  ),
                                ),
                              ),
                              SizedBox(width: 8.w),
                              GestureDetector(
                                onTap: () {
                                  controller.selectedTabIndex = 3;
                                  controller.update();
                                },
                                child: Container(
                                  padding: EdgeInsets.all(8.w),
                                  width: 100.w,
                                  alignment: Alignment.center,
                                  decoration: BoxDecoration(
                                      color: controller.selectedTabIndex == 3
                                          ? ColorUtility.colorFBF8FF
                                          : ColorUtility.color999999
                                               .withValues(alpha:0.10),
                                      borderRadius: BorderRadius.circular(4.w)),
                                  child: Text(
                                    'Completed',
                                    style: StyleUtility.ts12white400SoroFBF8FF
                                        .copyWith(
                                            color:
                                                controller.selectedTabIndex == 3
                                                    ? ColorUtility.color0D0D0E
                                                    : ColorUtility.colorDBDBDB),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      Expanded(
                          child: controller.selectedTabIndex == 0
                              ? const AllChallengesScreen()
                              : controller.selectedTabIndex == 1
                                  ? const OngoingChallengesScreen()
                                  : controller.selectedTabIndex == 2
                                      ? const JoinedChallengesScreen()
                                      : controller.selectedTabIndex == 3
                                          ? const CompletedChallengesScreen()
                                          : Container())
                    ],
                  ),
                ),
              )),
    );
  }
}
