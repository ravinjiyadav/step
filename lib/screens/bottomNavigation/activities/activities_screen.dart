// ignore_for_file: prefer_const_literals_to_create_immutables

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:screenshot/screenshot.dart';
import 'package:step_app/screens/bottomNavigation/activities/activities_controller.dart';
import 'package:step_app/screens/bottomNavigation/activities/activities_widget.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/widgets/no_data_found.dart';
import 'package:step_app/widgets/screenshot/screenshot_controller.dart';

class ActivitiesScreen extends StatefulWidget {
  const ActivitiesScreen({super.key});

  @override
  State<ActivitiesScreen> createState() => _ActivitiesScreenState();
}

class _ActivitiesScreenState extends State<ActivitiesScreen> {
  final ActivitiesController controller = Get.find();
  final ScreenShotCaptureController screenshotController = Get.find();

  @override
  void initState() {
    super.initState();

    // print("Total steps is ${context.read<DashBoardScreenProvider>().totalSteps}");

    // print('Total step: ${NavigationService.navigatorKey.currentContext?.read<DashBoardScreenProvider>().totalSteps.toString()}');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.transparent,
        title: Text(
          "Your Activity",
          style: StyleUtility.soraRegularWhiteTextStyle,
        ),
        actions: [
          InkWell(
            onTap: () {
              screenshotController
                  .screenShotCapture(controller.isLoadingScreenShot);
            },
            child: const Icon(
              Icons.share,
              color: Colors.white60,
            ),
          ),
          sizedboxWidth(20)
        ],
      ),
      body: SafeArea(
        child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: Obx(
              () => Stack(
                children: [
                  Screenshot(
                    controller: screenshotController.screenshotController,
                    child: SingleChildScrollView(
                      child: Container(
                        color: Colors.black,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            sizedboxheight(10.0),
                            dailyStepsDetails(controller),
                            sizedboxheight(20.0),
                            tabRowactivity(controller),
                            sizedboxheight(20.0),
                            barChart(controller),
                            // flchartBar()
                            sizedboxheight(10.0),
                            highestRecordList(controller)
                          ],
                        ),
                      ),
                    ),
                  ),
                  Obx(() => controller.isLoadingScreenShot.value
                      ? circleProgressIndCustomDialogBehv()
                      : Container())
                ],
              ),
            )),
      ),
    );
  }
}
