import 'package:get/get.dart';
import 'package:step_app/screens/drawer_menu/community_reward/business_expiry/business_expiry_controller.dart';

class BusinessExpiryBindings implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut(()=> BusinessExpiryController());
  }
}
