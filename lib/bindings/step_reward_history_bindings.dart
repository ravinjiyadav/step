import 'package:get/get.dart';
import 'package:step_app/screens/bottomNavigation/settings/stepRewardHistory/step_reward_history_controller.dart';

class StepRewardHistoryBindings implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => StepRewardHistoryController());
  }
}
