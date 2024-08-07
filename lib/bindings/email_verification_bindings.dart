import 'package:get/get.dart';

import '../screens/drawer_menu/email_verification/email_enter/email_enter_controller.dart';
import '../screens/drawer_menu/email_verification/otp_enter/otp_enter_controller.dart';

class EmailEnterForVerifyBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => EmailEnterForVerifyController());
  }
}

class OtpEnterForVerifyBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => OtpEnterForEmailVerifyController());
  }
}
