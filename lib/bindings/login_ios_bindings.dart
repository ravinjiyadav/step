import 'package:get/get.dart';
import '../screens/auth/connect wallet/connectwallet_controller.dart';
import '../screens/auth/login_signup_ios_users/login_ios/login_ios_controller.dart';

class LoginIosBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => LoginIosController());
    Get.lazyPut(() => ConnectWalletController());
  }
}
