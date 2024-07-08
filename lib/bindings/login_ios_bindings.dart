import 'package:get/get.dart';
import '../screens/auth/connect wallet/connectwallet_controller.dart';
import '../screens/auth/ios_login_signup_screen/login_ios/login_ios_controller.dart';

class LoginIosBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => LoginIosController());
    Get.lazyPut(() => ConnectWalletController());
  }
}
