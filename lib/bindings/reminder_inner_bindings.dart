import 'package:get/get.dart';
import 'package:step_app/screens/set_reminder_module/reminder_inner_page/reminder_inner_controller.dart';

class ReminderInnerBindings implements Bindings {
  @override
  void dependencies() {
   Get.lazyPut(()=> ReminderInnerController());
  }
}