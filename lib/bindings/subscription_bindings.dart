import 'package:get/get.dart';
import 'package:step_app/screens/drawer_menu/Subsciption/subscription_controller.dart';

class SubscriptionBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => SubscriptionController());
  }
}
