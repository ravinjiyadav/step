import 'package:get/get.dart';
import 'package:step_app/screens/drawer_menu/drawer_menu_screen/drawer_menu_controller.dart';
import 'package:step_app/user_controller/crypto_controller.dart';

class DrawerMenuBindings implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => DrawerMenuController());

    Get.lazyPut(() => CryptoController());
  }
}
