import 'package:get/get.dart';
import 'package:step_app/screens/auth/signup_android_users/signup_controller.dart';
import 'package:step_app/user_controller/crypto_controller.dart';

class SignUpBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => SignUpController());
    Get.lazyPut(() => CryptoController());
  }
}
