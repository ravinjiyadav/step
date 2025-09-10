import 'package:get/get.dart';
import 'package:step_app/screens/health_profile_setup/step_third/profile_info_country_controller.dart';

class ProfileInfoCountryBindings implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => ProfileInfoWithCountryController());
  }
}
