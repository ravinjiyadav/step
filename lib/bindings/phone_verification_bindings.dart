import 'package:get/get.dart';
import 'package:step_app/screens/drawer_menu/edit_profile/phone_otp_enter/phone_otp_enter_controller.dart';

class PhoneVerificationBindings implements Bindings{
  @override
  void dependencies() {
   Get.lazyPut(() => PhoneNoOtpEnterController());
  }
  
}