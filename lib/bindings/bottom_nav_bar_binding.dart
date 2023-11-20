import 'package:get/get.dart';
import 'package:step_app/bottomNavigation/bottom_nav_controller.dart';
import 'package:step_app/leaderboard/leaderboard_controller.dart';
import 'package:step_app/nft_packages/nft_package_controller.dart';

class BottomNavBarBindings implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => BottomNavBarController());
    // Get.lazyPut(() => DashboardController());

    Get.lazyPut(() => LeaderBoardController());
    Get.lazyPut(() => NftPackagesController());
  }
}
