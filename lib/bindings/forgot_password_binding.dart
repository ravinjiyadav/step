import 'package:get/get.dart';
import 'package:step_app/screens/auth/forgot_password/forgot_pass_controller.dart';

class ForgotPasswordBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => ForgotPasswordController());
  }
}
