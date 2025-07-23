import 'package:flutter/material.dart';
import 'package:step_app/utilities/image_utility.dart';
import 'package:step_app/routes/app_routes.dart';
import 'dart:async';

class InitialSplashScreen extends StatefulWidget {
  const InitialSplashScreen({Key? key}) : super(key: key);

  @override
  State<InitialSplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<InitialSplashScreen> {
  @override
  void initState() {
    super.initState();
    Timer(Duration(seconds: 4), () {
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
            image: AssetImage(ImageUtility.signUplatestBg),
            fit: BoxFit.fill,
          ),
        ),
        child: Image.asset(ImageUtility.logoGif),
      ),
    );
  }
}
