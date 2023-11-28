import 'package:get/get.dart';
import 'package:step_app/screens/bottomNavigation/settings/deposit/deposit_controller.dart';

class DepositBindings implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => DepositController());
  }
}
