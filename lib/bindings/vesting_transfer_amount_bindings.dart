import 'package:get/get.dart';
import 'package:step_app/screens/drawer_menu/wallet/vesting_transfer_amount/vesting_transfer_amount_controller.dart';

class VestingTransferAmountBindings implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => VestingTransferAmountController());
  }
}
