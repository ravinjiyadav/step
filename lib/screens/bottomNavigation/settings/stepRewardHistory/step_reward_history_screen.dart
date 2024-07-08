// ignore_for_file: prefer_const_constructors
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/screens/bottomNavigation/settings/stepRewardHistory/step_reward_history_controller.dart';
import 'package:step_app/screens/bottomNavigation/settings/stepRewardHistory/step_reward_history_widget.dart';
import 'package:step_app/widgets/appbars/common_appbar.dart';

class StepRewardHistoryScreen extends StatelessWidget {
  StepRewardHistoryScreen({super.key});
  final StepRewardHistoryController controller = Get.find();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: appbarOnlyTitleCenter("Step Reward History",
          centerTitle: false, isBackBtnShow: true),
      body: Padding(
          padding: EdgeInsets.all(14.w), child: stepRewardList(controller)),
    );
  }
}
