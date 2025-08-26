import 'package:get/get.dart';
import 'package:step_app/screens/drawer_menu/wallet/controller/wallet_controller.dart';
import 'package:step_app/screens/drawer_menu/wallet/migrate/migrate_controller.dart';
import 'package:step_app/screens/drawer_menu/withdraw/withdraw_controller.dart';

class MigrateBindings implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => MigrateController());
  }
}
