import 'package:get/get.dart';
import 'package:step_app/screens/drawer_menu/subsciption/subscription_controller.dart';

class SubscriptionBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => SubscriptionController());
  }
}
