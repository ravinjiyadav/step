// ignore_for_file: prefer_const_constructors, unused_field
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/screens/drawer_menu/stepRewardHistory/nft_box_reward/nft_box_reward_history.dart';
import 'package:step_app/screens/drawer_menu/stepRewardHistory/step_reward_history_controller.dart';
import 'package:step_app/screens/drawer_menu/stepRewardHistory/step_reward_list_widget.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/common_method.dart';
import 'package:step_app/utilities/gradient_tab_indicator.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/widgets/appbars/common_appbar.dart';
import 'package:step_app/widgets/no_data_found.dart';

class StepRewardHistoryScreen extends StatefulWidget {
  StepRewardHistoryScreen({super.key});

  @override
  State<StepRewardHistoryScreen> createState() =>
      _StepRewardHistoryScreenState();
}

class _StepRewardHistoryScreenState extends State<StepRewardHistoryScreen>
    with SingleTickerProviderStateMixin {
  final StepRewardHistoryController controller = Get.find();

  late TabController _tabController;

  final Gradient gradient = LinearGradient(
    colors: [
      ColorUtility.color41D2FF,
      ColorUtility.color7E42FF,
      ColorUtility.colorDD3FFF,
    ],
  );

  @override
  void initState() {
    _tabController = TabController(length: 2, vsync: this);
    super.initState();
  }

  Widget gradientText(String text, bool selected) {
    return selected
        ? ShaderMask(
            shaderCallback: (bounds) => gradient.createShader(
              Rect.fromLTWH(0, 0, bounds.width, bounds.height),
            ),
            child: Text(
              text,
              style: StyleUtility.soraRegularFBF8FFTextStyle.copyWith(
                fontSize: 16.sp,
              ),
            ),
          )
        : Text(
            text,
            style: StyleUtility.soraRegularFBF8FFTextStyle.copyWith(
              fontSize: 16.sp,
            ),
          );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: appbarOnlyTitleCenter(
        "Step Reward History",
        centerTitle: false,
        isBackBtnShow: true,
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Obx(
            () => controller.isLoading.value
                ? circleProgressIndCustom()
                : controller.stepRewardHistoryList.isEmpty
                ? NftBoxRewardHistory()
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: 16.h),

                      AnimatedBuilder(
                        animation: _tabController.animation!,
                        builder: (context, _) {
                          int selectedIndex = _tabController.index;
                          return TabBar(
                            controller: _tabController,
                            dividerColor: Colors.transparent,
                            indicator: GradientTabIndicator(
                              gradient: gradient,
                              indicatorHeight: 1,
                            ),
                            indicatorWeight: 0.2,
                            labelPadding: EdgeInsets.symmetric(horizontal: 6),
                            indicatorSize: TabBarIndicatorSize.tab,
                            labelColor: Colors.transparent,
                            unselectedLabelColor: Colors.transparent,
                            tabs: [
                              // Tab(
                              //     child: gradientText(
                              //         "Subscription", selectedIndex == 0)),
                              // Tab(
                              //     child: gradientText(
                              //         "NFT Box", selectedIndex == 1)),
                              Tab(
                                child: gradientText(
                                  "NFT Box",
                                  selectedIndex == 0,
                                ),
                              ),

                              Tab(
                                child: gradientText(
                                  //  "Subscription",
                                  CommonMethod.deviceTypeIsIos()
                                      ? "Shoe NFT"
                                      : "Subscription",
                                  selectedIndex == 1,
                                ),
                              ),
                            ],
                          );
                        },
                      ),
                      SizedBox(height: 20.h),
                      Expanded(
                        child: TabBarView(
                          controller: _tabController,
                          children: [
                            NftBoxRewardHistory(),
                            StepRewardListWidget(controller: controller),
                          ],
                        ),
                      ),
                    ],
                  ),
          ),
        ),
      ),
    );
  }

  // return Scaffold(

  //   body: Padding(
  //       padding: EdgeInsets.all(14.w), child: Column(
  //         children: [
  // stepRewardList(controller),
  //         ],
  //       )),
  // );
}
