import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:step_app/screens/bottomNavigation/activities/bmi__bmr_detail/widgets/speedometer_widget.dart';
import 'package:step_app/widgets/appbars/common_appbar.dart';

class BMIBMRDetailScreen extends StatelessWidget {
  
  const BMIBMRDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: appbarOnlyTitleCenter(
        "BMI",
        centerTitle: false,
        isBackBtnShow: true,
      ),
      body: Column(
        children: [
          SpeedometerWidget(),
          SizedBox(height: 22.h,)
        ],
      ),
    );
  }
}
