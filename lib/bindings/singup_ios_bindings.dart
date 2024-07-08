import 'package:get/get.dart';
import '../screens/auth/login_signup_ios_users/signup_ios/signup_ios_controller.dart';

class SignupIosBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => SignUpIosController());
  }
}
