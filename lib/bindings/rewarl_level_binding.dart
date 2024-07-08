import 'package:get/get.dart';
import 'package:step_app/screens/drawer_menu/reward%20level/reward_level_controller.dart';

class RewardLevelBindings implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => RewardlevelController());
  }
}
