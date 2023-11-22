import 'package:get/get.dart';
import 'package:step_app/screens/auth/selectCountry/select_country_controller.dart';

class SelectCountryBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => SelectCountryController());
  }
}
