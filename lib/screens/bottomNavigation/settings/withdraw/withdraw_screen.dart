import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/screens/bottomNavigation/settings/withdraw/withdraw_controller.dart';
import 'package:step_app/screens/bottomNavigation/settings/withdraw/withdraw_widget.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/image_utility.dart';
import 'package:step_app/widgets/appbars/common_appbar.dart';
import 'package:step_app/widgets/no_data_found.dart';

class WithdrawScreen extends StatefulWidget {
  const WithdrawScreen({super.key});

  @override
  State<WithdrawScreen> createState() => _WithdrawScreenState();
}

class _WithdrawScreenState extends State<WithdrawScreen> {
  final WithdrawController controller = Get.find();
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        removeFocusTwo();
      },
      child: Scaffold(
          backgroundColor: ColorUtility.bgColor,
          appBar: appbarOnlyTitleCenter("Withdraw",
              centerTitle: false, isBackBtnShow: true),
          body: SafeArea(
              child: Obx(() => controller.isLoading.value
                  ? circleProgressIndCustom()
                  : SingleChildScrollView(
                      keyboardDismissBehavior:
                          ScrollViewKeyboardDismissBehavior.onDrag,
                      child: Padding(
                          padding: EdgeInsets.symmetric(horizontal: 16.w),
                          child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                SizedBox(
                                  height: 10.h,
                                ),
                                Container(
                                  alignment: Alignment.center,
                                  child: Image.asset(ImageUtility.withdrawImage,
                                      width: MediaQuery.of(context).size.width),
                                ),
                                SizedBox(
                                  height: 24.h,
                                ),
                                withdrawContainer(controller),
                                SizedBox(
                                  height: 24.h,
                                ),
                                withdrawHistory(controller.withdrawHistoryList)
                              ])))))),
    );
  }
}
