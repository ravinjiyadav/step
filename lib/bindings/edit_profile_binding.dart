import 'package:get/get.dart';
import 'package:step_app/screens/bottomNavigation/settings/edit_profile/edit_profile_controller.dart';
import 'package:step_app/widgets/imagepicker/image_picker_controller.dart';

class EditProfileBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => EditProfileController());
    Get.lazyPut(() => ImagePickerController());
  }
}
