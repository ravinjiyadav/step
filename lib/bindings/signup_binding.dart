import 'package:get/get.dart';
import 'package:step_app/screens/auth/signup/controller/sign_up_controller.dart';
import 'package:step_app/screens/auth/signup/controller/signup_email_controller.dart';
import 'package:step_app/screens/auth/signup/controller/signup_mobile_controller.dart';
import 'package:step_app/screens/drawer_menu/edit_profile/country_state_city/country_state_city_controller.dart';

class SignupBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => SignUpController());
    Get.lazyPut(() => SignupMobileController());
    Get.lazyPut(() => SignupEmailController());
    Get.lazyPut(() => CountryStateCityController());
  }
}
