import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/screens/drawer_menu/deposit/deposit_controller.dart';
import 'package:step_app/screens/drawer_menu/deposit/deposit_widget.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/image_utility.dart';
import 'package:step_app/widgets/appbars/common_appbar.dart';
import 'package:step_app/widgets/no_data_found.dart';

import '../../../utilities/const_funtions.dart';

class DepositScreen extends StatelessWidget {
  DepositScreen({super.key});

  final DepositController controller = Get.find();

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        removeFocusTwo();
      },
      child: Scaffold(
          backgroundColor: ColorUtility.bgColor,
          appBar: appbarOnlyTitleCenter("Deposit",
              centerTitle: false, isBackBtnShow: true),
          body: SafeArea(
              child: Stack(
            children: [
              SingleChildScrollView(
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
                              child: Image.asset(ImageUtility.depositImage,
                                  width: MediaQuery.of(context).size.width),
                            ),
                            SizedBox(
                              height: 24.h,
                            ),
                            depositContainer(controller),
                            SizedBox(
                              height: 24.h,
                            ),
                            depositHistory(controller)
                          ]))),
              Obx(() => controller.isLoading1.value
                  ? circleProgressIndCustomDialogBehv()
                  : Container())
            ],
          ))),
    );
  }
}
