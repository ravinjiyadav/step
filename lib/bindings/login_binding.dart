import 'package:get/get.dart';
import 'package:step_app/screens/auth/login/login_controller.dart';
import 'package:step_app/user_controller/crypto_controller.dart';

class LoginBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => LoginController());
    Get.lazyPut(() => CryptoController(),fenix: true);
  }
}
