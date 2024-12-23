import 'package:get/get.dart';
import 'package:step_app/screens/bottomNavigation/notification/notification_list_controller.dart';

class NotificationListBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => NotificationListController());
  }
}
