import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:step_app/screens/bottomNavigation/settings/community/community_screen.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/image_utility.dart';
import 'package:step_app/widgets/appbars/common_appbar.dart';

class BuyYouFitnessScreen extends StatelessWidget {
  const BuyYouFitnessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: appbarOnlyTitleCenterBackgroundColorBlack(
          "Buy Your Fitness Accessories",
          centerTitle: false,
          isBackBtnShow: true),
      body: SafeArea(
          child: Center(
              child: Column(
        children: [
          commanComingSoonWidgetData('Buy Your Fitness\n Accessories is',
              ImageUtility.comingSoon, ImageUtility.buyYouFitnessAccessories),
        ],
      ))),
    );
  }
}
