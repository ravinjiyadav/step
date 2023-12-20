import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/screens/bottomNavigation/settings/reward%20level/reward_level_controller.dart';
import 'package:step_app/widgets/appbars/common_appbar.dart';
import 'package:step_app/widgets/no_data_found.dart';

class RewardLevelScreen extends StatelessWidget {
  RewardLevelScreen({Key? key}) : super(key: key);
  final RewardlevelController controller = Get.find();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: appbarOnlyTitleCenter('Reward Levels',
          isBackBtnShow: true, centerTitle: false),
      body: rewardLevelListview(controller),
    );
  }
}

Widget rewardLevelListview(RewardlevelController controller) {
  return Obx(() => controller.isLoading.value
      ? circleProgressIndCustom()
      : controller.rewardLevelList.isEmpty
          ? noDataFound()
          : ListView.builder(
              itemCount: controller.rewardLevelList.length,
              itemBuilder: (context, i) {
                return Container();
              }));
}
