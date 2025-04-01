import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/screens/bottomNavigation/activities/activities_controller.dart';
import 'package:step_app/screens/bottomNavigation/activities/activities_widget.dart';
import 'package:step_app/screens/bottomNavigation/activities/fl_bar_column_chart_widget.dart';
import 'package:step_app/screens/bottomNavigation/common_header/common_menu_header.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/enum.dart';
import 'package:step_app/utilities/image_utility.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/widgets/no_data_found.dart';

class NftBoxScreen extends StatefulWidget {
  const NftBoxScreen({super.key});

  @override
  State<NftBoxScreen> createState() => _NftBoxScreenState();
}

class _NftBoxScreenState extends State<NftBoxScreen> {
  final ActivitiesController controller = Get.find();

  @override
  Widget build(BuildContext context) {
    // String dailyMonthly =
    //     controller.tabSelected.value == ActivityTab.month ? "Monthly" : "Daily";
    return Scaffold(
        body: SafeArea(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
        child: Column(
          children: [
            CommonMenuHeader(),
            
            Text("NFT BOX SCREEN",style: TextStyle(
              color: Colors.white
            ),)
          ],
        ),
      ),
    ));
  }
}
