import 'package:get/get.dart';
import 'package:step_app/screens/drawer_menu/reward%20level/loyalty_program_detail/loyalty_program_detail_controller.dart';

class LoyaltyProgramDetailBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => LoyaltyProgramDetailController());
  }
}
