import 'package:get/get.dart';
import 'package:step_app/screens/health_profile_setup/profile_info_with_country/profile_info_country_controller.dart';

class ProfileInfoCountryBindings implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => ProfileInfoWithCountryController());
  }
}
