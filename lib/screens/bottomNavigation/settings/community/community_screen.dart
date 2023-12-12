import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/image_utility.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/widgets/appbars/common_appbar.dart';

class CommunityScreen extends StatelessWidget {
  const CommunityScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: appbarOnlyTitleCenterBackgroundColorBlack("Community",
          isBackBtnShow: true),
      body: SafeArea(
          child: Center(
              child: Column(
        children: [
          sizedboxheight(25.h),
          commanComingSoonWidgetData( "Community is",ImageUtility.comingSoon,ImageUtility.community),
        ],
      ))),
    );
  }
}

Widget commanComingSoonWidgetData(text,comingSoonImage,image) {
  return Column(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    crossAxisAlignment: CrossAxisAlignment.center,
    children: [
      Text(
       text,
        style: StyleUtility.ts24white400SoroFBF8FF,
      ),
      sizedboxheight(10.h),
      SizedBox(
          width: getWidth(0.6), child: Image.asset(comingSoonImage)),
      sizedboxheight(20.h),
      SizedBox(
          height: getHeight(0.7), child: Image.asset(image)),
    ],
  );
}
