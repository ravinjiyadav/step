import 'package:get/get.dart';
import 'package:step_app/screens/bottomNavigation/leaderboard/leaderboard_controller.dart';
import 'package:step_app/screens/drawer_menu/wallet/controller/referral_wallet_history_controller.dart';
import 'package:step_app/screens/drawer_menu/wallet/controller/step_wallet_history_controller.dart';
import 'package:step_app/screens/drawer_menu/wallet/controller/vesting_wallet_history_controller.dart';
import 'package:step_app/screens/drawer_menu/wallet/controller/wallet_controller.dart';
import 'package:step_app/user_controller/crypto_controller.dart';

class WalletBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => WalletController());

    Get.lazyPut(() => CryptoController());

    Get.lazyPut(() => StepWalletHistoryController());
    Get.lazyPut(() => ReferralWalletHistoryController());
    Get.lazyPut(() => VestingWalletHistoryController());
  }
}

class LeaderBoardBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => LeaderBoardController());
  }
}
