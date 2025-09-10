import 'package:get/get.dart';
import 'package:step_app/screens/health_profile_setup/step_second/life_style_goal_controller.dart';
import 'package:step_app/screens/health_profile_setup/step_first/user_health_profile_info/user_health_profile_info_controller.dart';

class LifeStyleGoalProfilBindings implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => LifeStyleGoalController());
    Get.lazyPut(() => UserHealthProfileInfoController());
  }
}
