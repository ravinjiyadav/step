import 'package:get/get.dart';
import 'package:step_app/screens/drawer_menu/vesting_transfer_amount/vesting_amount_transfer_controller.dart';

class VestingAmountTransferBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => VestingAmountTransferController());
  }
}
