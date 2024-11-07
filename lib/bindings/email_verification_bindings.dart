import 'package:get/get.dart';
import 'package:step_app/screens/drawer_menu/edit_profile/email_otp/otp_enter_controller.dart';

class OtpEnterForVerifyBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => OtpEnterForEmailVerifyController());
  }
}
