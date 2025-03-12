import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/screens/drawer_menu/staking/staking_controller.dart';
import 'package:step_app/screens/drawer_menu/staking/widgets/stake_history_listview.dart';
import 'package:step_app/screens/drawer_menu/staking/widgets/stake_view.dart';
import 'package:step_app/widgets/appbars/common_appbar.dart';

class StakingScreen extends StatefulWidget {
  const StakingScreen({super.key});

  @override
  State<StakingScreen> createState() => _StakingScreenState();
}

class _StakingScreenState extends State<StakingScreen> {
  @override
  Widget build(BuildContext context) {
    final StakingController controller = Get.find();
    return Scaffold(
        appBar: appbarOnlyTitleCenter("Staking",
            centerTitle: false, isBackBtnShow: true),
        body: SafeArea(
            child: SingleChildScrollView(
          child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(children: [
                StakeView(
                  controller: controller,
                ),
                SizedBox(
                  height: 30.h,
                ),
                StakeHistoryListview()
              ])),
        )));
  }
}


 // SimpleTextField(
                      //   controller: controller.amountController,
                      //   hintText: AppStrings.hintEnterAmount,
                      //   textInputType: TextInputType.number,
                      //   inputTextHeader: "",
                      //   validators: (val) {
                      //     return validateVestingAmountrequired(val);
                      //   },
                      // ),
                    