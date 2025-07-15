import 'package:get/get.dart';
import 'package:step_app/screens/bottomNavigation/activities/activities_controller.dart';
import 'package:step_app/screens/bottomNavigation/bottom_nav_controller.dart';
import 'package:step_app/screens/bottomNavigation/dashboard/dashboard_controller.dart';
import 'package:step_app/screens/bottomNavigation/nft_box/nft_box_controller.dart';
import 'package:step_app/screens/drawer_menu/edit_profile/country_state_city/country_state_city_controller.dart';
import 'package:step_app/screens/drawer_menu/edit_profile/edit_profile_controller.dart';
import 'package:step_app/screens/drawer_menu/wallet/controller/referral_wallet_history_controller.dart';
import 'package:step_app/screens/drawer_menu/wallet/controller/step_wallet_history_controller.dart';
import 'package:step_app/screens/drawer_menu/wallet/controller/vesting_wallet_history_controller.dart';
import 'package:step_app/screens/drawer_menu/wallet/controller/wallet_controller.dart';
import 'package:step_app/user_controller/crypto_controller.dart';
import 'package:step_app/widgets/screenshot/screenshot_controller.dart';
import '../screens/bottomNavigation/forecast/forecast_controller.dart';

class BottomNavBarBindings implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => BottomNavBarController());
    Get.lazyPut(() => DashboardController());
    Get.lazyPut(() => ActivitiesController());
    Get.lazyPut(() => ScreenShotCaptureController());
    Get.lazyPut(() => ForecastController());
    Get.lazyPut(() => EditProfileController());
    Get.lazyPut(() => NftBoxController());
    //wallet module
    Get.lazyPut(() => WalletController());
    Get.lazyPut(() => CryptoController(),fenix: true);
    Get.lazyPut(() => StepWalletHistoryController());
    Get.lazyPut(() => ReferralWalletHistoryController());
    Get.lazyPut(() => VestingWalletHistoryController());
    Get.lazyPut(() => CountryStateCityController());
  }
}
