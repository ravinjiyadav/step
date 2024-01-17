import 'package:get/get.dart';
import 'package:step_app/screens/bottomNavigation/settings/ticket_raise/ticket_raise_controller.dart';
import 'package:step_app/widgets/imagepicker/image_picker_controller.dart';

class TicketRaiseBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => TicketRaiseController());
    Get.lazyPut(() => ImagePickerController());
  }
}
