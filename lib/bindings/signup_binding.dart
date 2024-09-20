import 'package:get/get.dart';
import 'package:step_app/screens/auth/signup/controller/signup_email_controller.dart';

class SignupBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => SignupEmailController());
  }
}
