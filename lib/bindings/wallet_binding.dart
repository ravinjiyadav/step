import 'package:get/get.dart';
import 'package:step_app/screens/drawer_menu/wallet/wallet_controller.dart';

class WalletBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => WalletController());
  }
}
