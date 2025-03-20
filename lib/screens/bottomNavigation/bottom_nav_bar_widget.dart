import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:step_app/screens/bottomNavigation/bottom_nav_controller.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/const_funtions.dart';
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
        unselectedFontSize: 12,
        showUnselectedLabels: true,
        selectedLabelStyle:
            StyleUtility.bottomTabTextStyle.copyWith(fontSize: 12),
        onTap: (index) async {
          await controller.onTapBottomNavItem(index);
        },
        currentIndex: controller.bottomNavBarCurrentIndex.value,
        items: [
          bottomNavBarItem(
              controller.bottomNavBarCurrentIndex.value, 0, "Dashboard"),
          bottomNavBarItem(
              controller.bottomNavBarCurrentIndex.value, 1, "Activity"),
          // bottomNavBarItem(
          //     controller.bottomNavBarCurrentIndex.value, 2, "Leaderboard"),

          bottomNavBarItem(
              controller.bottomNavBarCurrentIndex.value, 2, "Wallet"),
          bottomNavBarItem(controller.bottomNavBarCurrentIndex.value, 3,
              deviceTypeIsIos() ? "Forecast" : "Subscriptions")
        ]),
  );
}

BottomNavigationBarItem bottomNavBarItem(
    int currentIndex, int itemIndex, String lable) {
  return BottomNavigationBarItem(
      icon: Container(
        margin: EdgeInsets.symmetric(vertical: 5.h),
        width: 22.h,
        height: 22.h,
        child: Image.asset(
          currentIndex == itemIndex
              ? getBottomNavSelectedItemImage(itemIndex)
              : getBottomNavUnSelectedItemImage(itemIndex),
          fit: BoxFit.contain,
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
    //  return ImageUtility.selectLeaderboardIcon;
      return ImageUtility.selectWalletIcon;
    case 3:
      return deviceTypeIsIos()
          ? ImageUtility.b4ss
          : ImageUtility.selectNftPackageIcon;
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
    //  return ImageUtility.unselectLeaderboardIcon;
      return ImageUtility.unSelectWalletIcon;
    case 3:
      return deviceTypeIsIos()
          ? ImageUtility.b4us
          : ImageUtility.unselectNftPackageIcon;
    default:
  }
  return "";
}
