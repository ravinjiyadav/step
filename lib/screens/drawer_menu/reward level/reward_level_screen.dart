import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/screens/drawer_menu/reward%20level/reward_level_controller.dart';
import 'package:step_app/screens/drawer_menu/reward%20level/reward_level_widget.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/widgets/appbars/common_appbar.dart';

class RewardLevelScreen extends StatelessWidget {
  RewardLevelScreen({Key? key}) : super(key: key);
  final RewardlevelController controller = Get.find();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: appbarOnlyTitleCenter('Walkers Loyalty Reward',
          isBackBtnShow: true, centerTitle: false),
      body: rewardLevelListview(controller),
    );
  }
}
