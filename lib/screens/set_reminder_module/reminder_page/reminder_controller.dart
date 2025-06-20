import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:step_app/logger/app_logger.dart';
import 'package:step_app/networking/api_service.dart';
import 'package:step_app/screens/set_reminder_module/models/reminder_list_model.dart';
import 'package:step_app/utilities/app_notifier.dart';

class ReminderController extends GetxController {
  RxBool isLoading = false.obs;
  RxBool isSwitched = false.obs;
  RxList<AllReminderList> allReminderList = <AllReminderList>[].obs;
  final ScrollController scrollController = ScrollController();

  int page = 1;
  int limit = 10;
  RxBool hasMore = true.obs;
  RxBool isFetchingMore = false.obs;

  // @override
  // void onInit() {
  //   super.onInit();
  //   getReminderListApi();
  //   scrollController.addListener(() {
  //     if (scrollController.position.pixels >=
  //             scrollController.position.maxScrollExtent - 200 &&
  //         hasMore.value &&
  //         !isFetchingMore.value) {
  //       getReminderListApi(isLoadMore: true);
  //     }
  //   });
  // }
  // @override
  // void onInit() {
  //   super.onInit();

  //   // 🔁 Always reset when initialized
  //   allReminderList.value = [];
  //   page = 1;
  //   hasMore.value = true;

  //   getReminderListApi();

  //   scrollController.addListener(() {
  //     if (scrollController.position.pixels >=
  //             scrollController.position.maxScrollExtent - 200 &&
  //         hasMore.value &&
  //         !isFetchingMore.value) {
  //       getReminderListApi(isLoadMore: true);
  //     }
  //   });
  // }

  @override
  void onClose() {
    scrollController.dispose();
    super.onClose();
  }

  @override
  void dispose() {
    scrollController.dispose();
    super.dispose();
  }

  String getDayName(AllReminderList item) {
    if (item.selectedDays?.isEmpty ?? false) {
      return item.days ?? "";
    } else {
      return (item.selectedDays as List<dynamic>).join(', ');
    }
  }

  // API CALL WITH PAGINATION
  Future<void> getReminderListApi({bool isLoadMore = false}) async {
    if (isLoadMore) {
      if (!hasMore.value) return; // Don't call if no more data
      isFetchingMore.value = true;
      page++;
    } else {
      isLoading.value = true;
      page = 1;
      allReminderList.value = [];
    }

    try {
      final Map res = await ApiService.getReminderListApi(page, limit);
      if (res["success"] == true) {
        final List dataList = res["data"] ?? [];
        final List<AllReminderList> fetchedList = dataList
            .map((e) => AllReminderList.fromJson(e))
            .toList();
        allReminderList.addAll(fetchedList);
        hasMore.value = fetchedList.length == limit;
      } else {
        AppLogger.logD("Failed to fetch reminder list: ${res['msg']}");
      }
    } catch (e) {
      AppLogger.logD("Error fetching reminder list: $e");
    } finally {
      isLoading.value = false;
      isFetchingMore.value = false;
    }
  }

  /////////////////////////////////////// Toggle switch
  void toggleSwitch(int id, bool val) async {
    try {
      int index = allReminderList.indexWhere((element) => element.id == id);
      if (index == -1) {
        AppLogger.logD("Item with id \$id not found in list");
        return;
      }
      allReminderList[index].isActive = val;
      allReminderList.refresh();

      await reminderActiveDeactiveApi(id, val);
    } catch (e) {
      AppLogger.logD("Error in toggleSwitch: \$e");
    }
  }

  Future<void> reminderActiveDeactiveApi(int id, bool value) async {
    try {
      isLoading.value = true;
      final Map<String, dynamic> rawData = {'id': id};
      final Map res = await ApiService.reminderStatusAPi(rawData);
      if (res["success"] == true) {
        AppLogger.logD("Updated the status $id");
      } else {
        toggleSwitchRevert(id, !value);
        AppLogger.logD("Failed to update status: \${res['msg']}");
      }
    } catch (e) {
      toggleSwitchRevert(id, !value);
      AppLogger.logD("Error updating status: \$e");
    } finally {
      isLoading.value = false;
    }
  }

  void toggleSwitchRevert(int id, bool val) async {
    try {
      int index = allReminderList.indexWhere((element) => element.id == id);
      if (index == -1) {
        AppLogger.logD("Item with id \$id not found in list");
        return;
      }
      allReminderList[index].isActive = val;
      allReminderList.refresh();
    } catch (e) {
      AppLogger.logD("Error in toggleSwitch: \$e");
    }
  }

  Future<void> getReminderDeleteApi(int id) async {
    try {
      isLoading.value = true;
      final Map<String, dynamic> rawData = {'id': id};
      final Map res = await ApiService.reminderDeleteAPi(rawData);
      if (res["success"] == true) {
        await getReminderListApi(isLoadMore: false);
        AppLogger.logD("Deleted the reminder \$id");
      } else {
        AppLogger.logD("Failed to delete reminder: \${res['msg']}");
      }
    } catch (e) {
      AppLogger.logD("Error deleting reminder: \$e");
    } finally {
      isLoading.value = false;
    }
  }

  void resetData() {
    AppLogger.logD("Reset Data");
    isLoading.value = false;
    hasMore.value = true;
    page = 1;
  }
}
