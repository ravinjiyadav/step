import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:step_app/routes/app_routes.dart';
import 'package:step_app/utilities/color_utility.dart';

class FloatingButtonSetReminderWidget extends StatelessWidget {
  const FloatingButtonSetReminderWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.bottomRight,
      child: FloatingActionButton(
        shape: const CircleBorder(),
        backgroundColor: Colors.transparent,
        onPressed: () {
          Routes.newReminderScreen();
        },
        child: Container(
          width: 50.0,
          padding: EdgeInsets.all(10.sp),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: LinearGradient(colors: ColorUtility.blueGradientColor),
          ),
          child: const Icon(Icons.add, color: Colors.white, size: 30.0),
        ),
      ),
    );
  }
}
