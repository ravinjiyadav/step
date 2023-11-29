// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:step_app/screens/bottomNavigation/activities/activities_screen.dart';
import 'package:step_app/screens/bottomNavigation/dashboard/dashboard_screen.dart';
import 'package:step_app/screens/bottomNavigation/leaderboard/leaderboard_screen.dart';
import 'package:step_app/screens/bottomNavigation/nft_packages/nft_packages_screen.dart';
import 'package:step_app/widgets/dialogs.dart';

class BottomNavBarController extends GetxController {
  RxInt bottomNavBarCurrentIndex = 0.obs;
  RxList bottombarScreensList = [

    DashBoardScreen(),

  //  DashBoardScreenOld(),

    ActivitiesScreen(),
    // Center(
    //   child: Text("About"),
    // ),
    LeaderBoardScreen(),
    NftPackagesScreen()
  ].obs;

  onitemtap(index) {
    bottomNavBarCurrentIndex = index;
  }

  Future<bool> onbottomBackClick(context) async {
    if (bottomNavBarCurrentIndex.value == 0) {
      bool a = await onWillPopExistApp(context);

      return Future(() => a);
    } else {
      bottomNavBarCurrentIndex.value = 0;
      return Future(() => false);
    }
  }
}
