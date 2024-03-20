import 'package:get/get.dart';
import 'package:step_app/screens/bottomNavigation/settings/wallet/wallet_controller.dart';
import 'package:step_app/screens/bottomNavigation/settings/withdraw/withdraw_controller.dart';

class WithdrawBindings implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => WithdrawController());
    Get.lazyPut(() => WalletController());
  }
}
