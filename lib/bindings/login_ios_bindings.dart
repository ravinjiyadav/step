import 'package:get/get.dart';
import '../screens/auth/login_signup_android_user/login_android/login_android_controller.dart';
import '../screens/auth/login_signup_ios_users/login_ios/login_ios_controller.dart';

class LoginIosBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => LoginIosController());
    Get.lazyPut(() => LoginAndroidController());
  }
}
