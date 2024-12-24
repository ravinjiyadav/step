import 'package:get/get.dart';
import 'package:step_app/screens/bottomNavigation/notification/details/notification_detail_controller.dart';
import 'package:step_app/screens/bottomNavigation/notification/list/notification_list_controller.dart';

class NotificationListBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => NotificationListController());
  }
}


class NotificationDetailsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => NotificationDetailsController());
  }
}
