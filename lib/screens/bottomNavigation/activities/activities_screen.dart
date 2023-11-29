import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/screens/bottomNavigation/activities/activities_controller.dart';
import 'package:step_app/screens/bottomNavigation/activities/activities_widget.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/utilities/text_size_utility.dart';
import 'package:step_app/widgets/appbars/common_appbar.dart';

class ActivitiesScreen extends StatefulWidget {
  const ActivitiesScreen({super.key});

  @override
  State<ActivitiesScreen> createState() => _ActivitiesScreenState();
}

class _ActivitiesScreenState extends State<ActivitiesScreen> {
  final ActivitiesController controller = Get.find();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: appbarOnlyTitleCenter("Your Activity"),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(8.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            // mainAxisAlignment: MainAxisAlignment.center,
            children: [
              sizedboxheight(16.0),
              Align(
                alignment: Alignment.center,
                child: Text(
                  "6,050 Steps",
                  style: StyleUtility.ts24white400SoroFBF8FF.copyWith(
                    color: ColorUtility.colorE8E8E8,
                  ),
                ),
              ),
              Text(
                "Goal: 10,000 Steps",
                style: StyleUtility.ts14white400Soro.copyWith(
                  color: ColorUtility.color999999,
                ),
              ),
              sizedboxheight(20.0),
            //  Obx(() => tabRowactivity(controller)),
              sizedboxheight(20.0),
            //  barChart()
              // flchartBar()
            ],
          ),
        ),
      ),
    );
  }
}
