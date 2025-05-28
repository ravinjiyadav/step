import 'package:get/get.dart';
import 'package:step_app/screens/drawer_menu/edit_profile/update_health_profile_screen/update_health_profile_controller.dart';

class UpdateHealthProfileBindings implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => UpdateHealthProfileController());
  }
}
