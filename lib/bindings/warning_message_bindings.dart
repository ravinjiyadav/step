import 'package:get/get.dart';
import 'package:step_app/screens/auth/warning_screen/warning_message_controller.dart';

class WarningMessageBindings implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => WarningMessageController());
  }
}
