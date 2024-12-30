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
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          Container(
            margin: EdgeInsets.only(top: 10.0, left: 16.w, right: 16.w,bottom: 10),
            child: Text(
              "Note : Users will receive Walkers Loyalty Rewards based on Community Reward capping. To unlock these rewards, users must engage in daily business activities.",
              style: StyleUtility.ts24white400SoroFBF8FF.copyWith(fontSize: 12.sp),
            ),
          ),
          Expanded(child: rewardLevelListview(controller)),
        ],
      ),
    );
  }
}
