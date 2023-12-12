import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:step_app/screens/bottomNavigation/settings/community/community_screen.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/image_utility.dart';
import 'package:step_app/widgets/appbars/common_appbar.dart';

class ConsultDietitionScreen extends StatelessWidget {
  const ConsultDietitionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: appbarOnlyTitleCenterBackgroundColorBlack("Consult Dietian",
          isBackBtnShow: true),
      body: SafeArea(
          child: Center(
              child: Column(
        children: [
          sizedboxheight(25.h),
          commanComingSoonWidgetData('Consult Dietitian is',
              ImageUtility.comingSoon, ImageUtility.consultDIETITIAN),
        ],
      ))),
    );
   
  }
}
