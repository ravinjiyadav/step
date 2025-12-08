import 'package:get/get.dart';
import 'package:step_app/screens/drawer_menu/wallet/credit/credit_history_controller.dart';

class CreditHistoryBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<CreditHistoryController>(() => CreditHistoryController());
  }
}
