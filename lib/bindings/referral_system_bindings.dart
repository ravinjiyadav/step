import 'package:get/get.dart';
import 'package:step_app/screens/bottomNavigation/settings/referralSystem/referral_system_controller.dart';

class ReferralSystemBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => ReferralSystemController());
  }
}
