import 'package:get/get.dart';
import 'package:step_app/screens/health_profile_setup/step_first/user_health_profile_info/user_health_profile_info_controller.dart';

class HealthProfileBindings implements Bindings{
  @override
  void dependencies() {
    Get.lazyPut(() => UserHealthProfileInfoController());
  }

}