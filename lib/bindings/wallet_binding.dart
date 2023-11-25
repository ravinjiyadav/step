import 'package:get/get.dart';
import 'package:step_app/screens/bottomNavigation/settings/wallet/wallet_controller.dart';

class WalletBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => WalletController());
  }
}
