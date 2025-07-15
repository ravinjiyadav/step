import 'package:get/get.dart';
import 'package:step_app/screens/health_profile_setup/life_style_goal/life_style_goal_controller.dart';
import 'package:step_app/screens/health_profile_setup/user_health_profile_info/user_health_profile_info_controller.dart';

class LifeStyleGoalProfilBindings implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => LifeStyleGoalController());
    Get.lazyPut(() => UserHealthProfileInfoController());
  }
}
