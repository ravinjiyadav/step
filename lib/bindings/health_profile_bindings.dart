import 'package:get/get.dart';
import 'package:step_app/screens/health_profile/health_profile_controller.dart';

class HealthProfileBindings implements Bindings{
  @override
  void dependencies() {
    Get.lazyPut(() => HealthProfileController());
  }

}