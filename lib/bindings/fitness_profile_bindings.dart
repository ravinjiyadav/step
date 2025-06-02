import 'package:get/get.dart';
import 'package:step_app/screens/health_profile/fitness_goal/fitness_goal_controller.dart';

class FitnessProfileBindings implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => FitnessProfileController());
  }
}
