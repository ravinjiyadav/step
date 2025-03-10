import 'package:get/get.dart';
import 'package:step_app/screens/drawer_menu/vesting_wallet/vesting_wallet_controller.dart';

class VestingWalletBindings implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => VestingWalletController());
  }
}
