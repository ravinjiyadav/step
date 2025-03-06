import 'package:get/get.dart';
import 'package:step_app/screens/drawer_menu/community_reward/community_reward_controller.dart';

class CommunityRewardBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => CommunityRewardController());
  }
}
