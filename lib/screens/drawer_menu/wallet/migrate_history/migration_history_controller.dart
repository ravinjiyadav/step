import 'package:get/get.dart';
import 'package:step_app/logger/app_logger.dart';
import 'package:step_app/networking/repository/withdraw_wallet_repository.dart';
import 'package:step_app/utilities/app_notifier.dart';

import 'migration_history_model.dart';

class MigrationHistoryController extends GetxController {
  RxList<Data> migrationHistoryList = <Data>[].obs;

  RxBool isLoading = false.obs;

  Future<void> fetchMigrationHistory(int id) async {
    AppLogger.logD("id is => $id");
    isLoading.value = true;

    final Map<String, dynamic> rawData = {"migration_id": id};

    try {
      await WithdrawWalletRepository.migrationListById(rawData)
          .then((value) async {
            if (value.success == true) {
              migrationHistoryList.value = value.data ?? [];
            } else {
              AppNotifier.showErrorSnackBar(message: value.msg ?? "");
              AppLogger.logD(value.msg ?? "");
            }
            isLoading.value = false;
          })
          .onError((error, stackTrace) async {
            AppLogger.logD(error.toString());
            isLoading.value = false;
            AppNotifier.showErrorSnackBar(message: error.toString());
          });
    } catch (e) {
      AppLogger.logD("Error: $e");
    } finally {
      isLoading.value = false;
    }
  }
}
