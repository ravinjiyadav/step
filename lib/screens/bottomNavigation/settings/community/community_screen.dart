import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/image_utility.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/widgets/appbars/common_appbar.dart';

class CommunityScreen extends StatelessWidget {
  const CommunityScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Container(
      width: getWidth(),
      height: double.infinity,
      decoration: const BoxDecoration(
          image: DecorationImage(
              image: ExactAssetImage(
                ImageUtility.community,
              ),
              fit: BoxFit.cover)),
      child: SafeArea(
          child: Column(
        children: [
          Padding(
            padding: EdgeInsets.all(15.w),
            child: appBarRow("Community"),
          ),
        ],
      )),
    ));
  }
}
