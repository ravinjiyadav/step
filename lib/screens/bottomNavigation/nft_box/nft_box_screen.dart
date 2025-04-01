import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/screens/bottomNavigation/activities/activities_controller.dart';
import 'package:step_app/screens/bottomNavigation/common_header/common_menu_header.dart';
import 'package:step_app/utilities/color_utility.dart';

class NftBoxScreen extends StatefulWidget {
  const NftBoxScreen({super.key});

  @override
  State<NftBoxScreen> createState() => _NftBoxScreenState();
}

class _NftBoxScreenState extends State<NftBoxScreen> {
  final ActivitiesController controller = Get.find();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: ColorUtility.color0E0E0F,
        body: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
            child: Column(
              children: [
                CommonMenuHeader(),
                Text(
                  "NFT BOX SCREEN",
                  style: TextStyle(color: Colors.white),
                )
              ],
            ),
          ),
        ));
  }
}
