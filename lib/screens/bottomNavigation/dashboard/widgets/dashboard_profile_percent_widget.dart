import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:step_app/routes/app_routes.dart';
import 'package:step_app/screens/bottomNavigation/dashboard/dashboard_controller.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';

class DashboarProfilePercentWidget extends StatelessWidget {
  final DashboardController controller;
  final int percentData;
  const DashboarProfilePercentWidget({
    super.key,
    required this.controller,
    required this.percentData,
  });

  @override
  Widget build(BuildContext context) {
    double percent = (percentData ?? 0) / 100;
    if (percent < 0) {
      percent = 0.0;
    } else if (percent > 1) {
      percent = 1.0;
    }
    return InkWell(
      onTap: () {
        Routes.updateHealthProfileScreen();
      },
      child: Container(
        width: double.infinity,
        margin: EdgeInsets.only(left: 10.sp, right: 16.sp, top: 8.sp),
        padding: EdgeInsets.symmetric(horizontal: 16.sp, vertical: 12.sp),
        decoration: BoxDecoration(
          color: ColorUtility.color5C65E1.withValues(alpha: 0.16),
          borderRadius: BorderRadius.circular(18.sp),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              "Update Health Profile.",
              style: StyleUtility.soraRegularFFFFFTextStyle.copyWith(
                fontSize: 14.sp,
              ),
            ),
            CircularPercentIndicator(
              radius: 25.0,
              lineWidth: 4.0,
              percent: percent,
              center: Text(
                "${percentData.toString()}%",
                style: StyleUtility.soraRegularFFFFFTextStyle.copyWith(
                  fontSize: 10.sp,
                ),
              ),
              progressColor: ColorUtility.color53CFD2,
              backgroundColor: Colors.white12,
              circularStrokeCap: CircularStrokeCap.round,
            ),
          ],
        ),
      ),
    );
  }
}
