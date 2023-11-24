import 'package:get/get.dart';
import 'package:step_app/screens/bottomNavigation/settings/help%20support/help_support_controller.dart';

class HelpSupportBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => HelpSupportController());
  }
}
