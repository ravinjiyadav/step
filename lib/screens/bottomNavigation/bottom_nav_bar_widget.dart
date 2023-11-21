import 'package:flutter/material.dart';
import 'package:step_app/screens/bottomNavigation/bottom_nav_controller.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/image_utility.dart';

import '../../utilities/style_utility.dart';

bottomNavBarPagewidget(BottomNavBarController controller) {
  return SizedBox(
    // height: getHeight(0.08),
    child: BottomNavigationBar(
        // elevation: 5,
        type: BottomNavigationBarType.fixed,
        // backgroundColor: colorPrimary191A23,
        // selectedItemColor: colorGoldenF8CC4B,
        // unselectedItemColor: colorBlack,
        backgroundColor: Colors.black,
        selectedItemColor: ColorUtility.colorFBF8FF,
        unselectedItemColor: ColorUtility.color999999,
        // showUnselectedLabels: true,
        // showSelectedLabels: true,
        // selectedFontSize: 0,
        // unselectedFontSize: 0,
        showUnselectedLabels: true,
        selectedLabelStyle:
            StyleUtility.bottomTabTextStyle.copyWith(fontSize: 10),
        onTap: (index) {
          controller.bottomNavBarCurrentIndex.value = index;
          if (index == 0) {
            // final DashboardController dashboardController = Get.find();
            // dashboardController.refreshPage();

            //   closeTimers('closeAll');
          } else if (index == 1) {
            // final PackagePurchaseController packagePurchaseController =
            //     Get.find();
            // packagePurchaseController.refreshPage();
          } else if (index == 2) {
            // final PrizeDashboardController prizeDashboardController =
            //     Get.find();
            // prizeDashboardController.refreshPage();
          } else if (index == 3) {
            // final AffiliateSystemController affiliateSystemController =
            //     Get.find();
            // affiliateSystemController.refreshPage();
          }
        },
        currentIndex: controller.bottomNavBarCurrentIndex.value,
        items: [
          bottomNavBarItem(
              controller.bottomNavBarCurrentIndex.value, 0, "Dashboard"),
          bottomNavBarItem(
              controller.bottomNavBarCurrentIndex.value, 1, "Activity"),
          bottomNavBarItem(
              controller.bottomNavBarCurrentIndex.value, 2, "Leaderboard"),
          bottomNavBarItem(
              controller.bottomNavBarCurrentIndex.value, 3, "NFT Package")
        ]),
  );
}

BottomNavigationBarItem bottomNavBarItem(
    int currentIndex, int itemIndex, String lable) {
  return BottomNavigationBarItem(
      icon: Padding(
        padding: const EdgeInsets.all(5),
        child: Image.asset(
          currentIndex == itemIndex
              ? getBottomNavSelectedItemImage(itemIndex)
              : getBottomNavSelectedItemImage(itemIndex),
          width: 22,
        ),
      ),
      label: lable);
}

String getBottomNavSelectedItemImage(int itemIndex) {
  switch (itemIndex) {
    case 0:
      return ImageUtility.selectDashboardIcon;
    case 1:
      return ImageUtility.selectActivityIcon;
    case 2:
      return ImageUtility.selectLeaderboardIcon;
    case 3:
      return ImageUtility.selectNftPackageIcon;
    default:
  }
  return "";
}

String getBottomNavUnSelectedItemImage(int itemIndex) {
  switch (itemIndex) {
    case 0:
      return ImageUtility.unselectDashboardIcon;
    case 1:
      return ImageUtility.unselectActivityIcon;
    case 2:
      return ImageUtility.unselectLeaderboardIcon;
    case 3:
      return ImageUtility.unselectNftPackageIcon;
    default:
  }
  return "";
}
