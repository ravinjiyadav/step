import 'package:get/get.dart';
import 'package:step_app/screens/bottomNavigation/settings/ticket_raise/chat/chat_controller.dart';

class ChatBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => ChatController());
  }
}
