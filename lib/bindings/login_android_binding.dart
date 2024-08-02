import 'package:get/get.dart';
import 'package:step_app/screens/auth/login_signup_android_user/login_android/login_android_controller.dart';
import 'package:step_app/user_controller/crypto_controller.dart';

class LoginAndroidBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => LoginAndroidController());
    Get.lazyPut(() => CryptoController());
  }
}
