import 'package:get/get.dart';
import 'package:step_app/screens/bottomNavigation/settings/matching_bonus/matching_bonous_controller.dart';

class MatchingBonousBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => MatchingBonusController());
  }
}
