import 'package:get/get.dart';
import 'package:step_app/screens/drawer_menu/wallet/screens/transfer/transfer_controller.dart';

class TransferBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => TransferController());
  }
}
