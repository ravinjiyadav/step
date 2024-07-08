import 'package:get/get.dart';
import 'package:step_app/screens/bottomNavigation/activities/activities_controller.dart';
import 'package:step_app/screens/bottomNavigation/bottom_nav_controller.dart';
import 'package:step_app/screens/bottomNavigation/dashboard/dashboard_controller.dart';
import 'package:step_app/screens/bottomNavigation/leaderboard/leaderboard_controller.dart';
import 'package:step_app/screens/bottomNavigation/nft_packages/nft_package_controller.dart';
import 'package:step_app/screens/bottomNavigation/settings/edit_profile/edit_profile_controller.dart';
import 'package:step_app/widgets/screenshot/screenshot_controller.dart';

import '../screens/bottomNavigation/forecast/forecast_controller.dart';

class BottomNavBarBindings implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => BottomNavBarController());
    Get.lazyPut(() => DashboardController());
    Get.lazyPut(() => ActivitiesController());
    Get.lazyPut(() => ScreenShotCaptureController());
    Get.lazyPut(() => LeaderBoardController());
    Get.lazyPut(() => NftPackagesController());
    Get.lazyPut(() => ForecastController());
    Get.lazyPut(() => EditProfileController());
  }
}
