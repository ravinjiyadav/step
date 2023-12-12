import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:step_app/screens/bottomNavigation/settings/community/community_screen.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/image_utility.dart';
import 'package:step_app/widgets/appbars/common_appbar.dart';

class DoctorsPanelScreen extends StatelessWidget {
  const DoctorsPanelScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: appbarOnlyTitleCenterBackgroundColorBlack("Doctors Panel",
          isBackBtnShow: true),
      body: SafeArea(
          child: Center(
              child: Column(
        children: [
          sizedboxheight(25.h),
          commanComingSoonWidgetData('Doctors Panel is',
              ImageUtility.comingSoon, ImageUtility.doctorsPanel),
        ],
      ))),
    );
  }
}
