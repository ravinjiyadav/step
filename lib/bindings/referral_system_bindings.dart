import 'package:get/get.dart';
import 'package:step_app/screens/drawer_menu/referralSystem/referral_system_controller.dart';

class ReferralSystemBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => ReferralSystemController());
  }
}
