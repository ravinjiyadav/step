import 'package:get/get.dart';
import 'package:step_app/screens/drawer_menu/ticket_raise/chat/chat_controller.dart';

class ChatBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => ChatController());
  }
}
