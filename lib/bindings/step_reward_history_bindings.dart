import 'package:get/get.dart';
import 'package:step_app/screens/drawer_menu/stepRewardHistory/step_reward_history_controller.dart';

import '../screens/drawer_menu/stepRewardHistory/nft_box_reward/nft_box_reward_controller.dart';

class StepRewardHistoryBindings implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => StepRewardHistoryController());
    Get.lazyPut(() => NftBoxRewardController());
  }
}
