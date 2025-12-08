import 'package:get/get.dart';
import 'package:step_app/screens/drawer_menu/wallet/migrate_history/migration_history_controller.dart';

class MigrationHistoryBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => MigrationHistoryController());
  }
}
