import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/utilities/image_utility.dart';
import 'splash_screen_controller.dart';

class SplashScreen extends StatelessWidget {
  SplashScreen({Key? key}) : super(key: key);
  final SplashScreenController splashScreenController = Get.find();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Container(
      width: MediaQuery.of(context).size.width,
      height: double.infinity,
      decoration: const BoxDecoration(
        image: DecorationImage(
            image: AssetImage(ImageUtility.splashBgImage), fit: BoxFit.fill),
      ),
      child: Center(
        child: Image.asset(
          ImageUtility.logo,
          width: 81.w,
          fit: BoxFit.fill,
        ),
      ),
    ));
  }
}
