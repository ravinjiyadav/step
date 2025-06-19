import 'package:get/get.dart';
import 'package:step_app/screens/set_reminder_module/edit_reminder/edit_reminder_controller.dart';
import 'package:step_app/screens/set_reminder_module/new_reminder/new_remainder_controller.dart';
import 'package:step_app/screens/set_reminder_module/reminder_inner_page/reminder_inner_controller.dart';
import 'package:step_app/screens/set_reminder_module/reminder_page/reminder_controller.dart';

class ReminderBindings implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ReminderController>(() => ReminderController());
  }
}
class NewReminderBindings implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut<NewReminderController>(() => NewReminderController());
    Get.lazyPut(() => ReminderController());
  }
}
class EditReminderBindings implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut<EditReminderController>(() => EditReminderController());
  }
}
class ReminderInnerScreenBindings implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => ReminderInnerController());
  }
}


