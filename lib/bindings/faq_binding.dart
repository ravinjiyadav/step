import 'package:get/get.dart';
import 'package:step_app/screens/bottomNavigation/settings/faq/faq_controller.dart';

class FaqBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => FaqController());
  }
}
