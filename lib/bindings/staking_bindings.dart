import 'package:get/get.dart';
import 'package:step_app/screens/drawer_menu/staking/staking_controller.dart';

class StakingBindings implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => StakingController());
  }
}
