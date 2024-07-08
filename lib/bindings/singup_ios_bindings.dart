import 'package:get/get.dart';
import '../screens/auth/ios_login_signup_screen/signup_ios/signup_ios_controller.dart';

class SignupIosBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => SignUpIosController());
  }
}
