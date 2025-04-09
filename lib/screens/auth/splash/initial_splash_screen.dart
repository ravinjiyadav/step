import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:step_app/routes/app_routes.dart';
import 'package:step_app/utilities/image_utility.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/utilities/text_size_utility.dart';

class InitialSplashScreen extends StatefulWidget {
  const InitialSplashScreen({Key? key}) : super(key: key);

  @override
  State<InitialSplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<InitialSplashScreen> {
  @override
  void initState() {
    super.initState();
    Timer(Duration(seconds: 3), () {
      Routes.splashScreen();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Container(
            width: MediaQuery.of(context).size.width,
            height: double.infinity,
            decoration: const BoxDecoration(
              image: DecorationImage(
                  image: AssetImage(ImageUtility.splashBgImage),
                  fit: BoxFit.fill),
            ),
            child: Stack(
              children: [
                Container(
                  alignment: Alignment.bottomCenter,
                  child: Image.asset(
                    ImageUtility.dashboardFooterGif,
                    width: double.infinity,
                    height: 139.h,
                    fit: BoxFit.fill,
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset(
                      ImageUtility.logo,
                      width: 162.w,
                      fit: BoxFit.fill,
                    ),
                    SizedBox(
                      height: 14.h,
                      width: double.infinity,
                    ),
                    Image.asset(
                      ImageUtility.stepMintTextImage,
                      height: 56.h,
                      fit: BoxFit.fill,
                    ),
                    SizedBox(
                      height: 14.h,
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 20.w),
                      child: Text(
                        " Transform Steps into\nStrength & Rewards",
                        style: StyleUtility.soro400colorD2D2D2
                            .copyWith(fontSize: TextSizeUtility.textSize16.sp),
                        textAlign: TextAlign.center,
                      ),
                    )
                  ],
                ),
              ],
            )));
  }
}
