// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import 'package:step_app/logger/app_logger.dart';
import 'package:step_app/screens/bottomNavigation/bottom_nav_bar_widget.dart';
import 'package:step_app/screens/bottomNavigation/bottom_nav_controller.dart';
import 'package:step_app/screens/bottomNavigation/dashboard/dashboard_screen_provider.dart';

class BottomNavigationScreen extends StatefulWidget {
  const BottomNavigationScreen({super.key});

  @override
  State<BottomNavigationScreen> createState() => _BottomNavigationScreenState();
}

class _BottomNavigationScreenState extends State<BottomNavigationScreen>
    with WidgetsBindingObserver {
  final BottomNavBarController controller = Get.find();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this); // for onResume

    controller.updateFcmToken();
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() => WillPopScope(
          onWillPop: () {
            return controller.onbottomBackClick(context);
          },
          child: Scaffold(
            body: controller.bottombarScreensList[
                controller.bottomNavBarCurrentIndex.value],
            bottomNavigationBar: bottomNavBarPagewidget(
              controller,
            ),
          ),
        ));
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      // Handle onResume event
      AppLogger.logD('App has resumed on bottom bar');
      AppLogger.logD(
          'App has resumed ${context.read<DashBoardScreenProvider>().totalSteps}');

      context.read<DashBoardScreenProvider>().onResumeApp();
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }
}
