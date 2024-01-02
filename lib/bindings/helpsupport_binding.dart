import 'package:get/get.dart';
import 'package:step_app/screens/bottomNavigation/settings/help%20support/help_support_controller.dart';
import 'package:step_app/widgets/imagepicker/image_picker_controller.dart';

class HelpSupportBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => HelpSupportController());
    Get.lazyPut(() => ImagePickerController());
  }
}
