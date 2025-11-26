import 'package:get/get.dart';
import 'package:step_app/screens/bottomNavigation/activities/activities_controller.dart';
import 'package:step_app/screens/bottomNavigation/bottom_nav_controller.dart';
import 'package:step_app/screens/bottomNavigation/dashboard/dashboard_controller.dart';
import 'package:step_app/screens/bottomNavigation/nft_box/nft_box_controller.dart';
import 'package:step_app/screens/drawer_menu/edit_profile/edit_profile_controller.dart';
import 'package:step_app/screens/drawer_menu/wallet/screens/history/business_coin/business_coin_wallet_history_controller.dart';
import 'package:step_app/screens/drawer_menu/wallet/screens/history/lagacy/legacy_wallet_history_controller.dart';
import 'package:step_app/screens/drawer_menu/wallet/screens/history/business/business_wallet_history_controller.dart';
import 'package:step_app/screens/drawer_menu/wallet/screens/history/nft_box/nft_box_wallet_history_controller.dart';
import 'package:step_app/screens/drawer_menu/wallet/screens/history/stepmint/step_wallet_history_controller.dart';
import 'package:step_app/screens/drawer_menu/wallet/controller/vesting_wallet_history_controller.dart';
import 'package:step_app/screens/drawer_menu/wallet/controller/wallet_controller.dart';
import 'package:step_app/user_controller/crypto_controller.dart';
// import 'package:step_app/widgets/screenshot/screenshot_controller.dart';
import '../screens/bottomNavigation/forecast/forecast_controller.dart';

class BottomNavBarBindings implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => BottomNavBarController());
    Get.lazyPut(() => DashboardController());
    Get.lazyPut(() => ActivitiesController());
    // Get.lazyPut(() => ScreenShotCaptureController());
    Get.lazyPut(() => ForecastController());
    Get.lazyPut(() => EditProfileController());
    Get.lazyPut(() => NftBoxController());
    //wallet module
    Get.lazyPut(() => WalletController());
    Get.lazyPut(() => CryptoController(),fenix: true);
    Get.lazyPut(() => NFTBoxWalletHistoryController());
    Get.lazyPut(() => LegacyWalletHistoryController());
    Get.lazyPut(() => BusinessCoinWalletHistoryController());
    Get.lazyPut(() => StepWalletHistoryController());
    Get.lazyPut(() => BusinessWalletHistoryController());
    Get.lazyPut(() => VestingWalletHistoryController());
  }
}
