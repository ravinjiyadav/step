import 'package:get/get.dart';
import 'package:step_app/screens/auth/login_signup_android_user/signup_android/signup_android_controller.dart';
import 'package:step_app/user_controller/crypto_controller.dart';

class SignUpAndroidBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => SignUpAndoridController());
    Get.lazyPut(() => CryptoController());
  }
}
