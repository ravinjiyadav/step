// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:step_app/logger/app_logger.dart';
// import 'package:step_app/networking/api_service.dart';
// import 'package:step_app/screens/set_reminder_module/models/reminder_list_model.dart';

// class ReminderController extends GetxController {
//   RxBool isLoading = false.obs;
//   RxBool isSwitched = false.obs;
//   RxList<AllReminderList> allReminderList = <AllReminderList>[].obs;
//   final ScrollController scrollController = ScrollController();

//   int page = 1;
//   int limit = 10;
//   RxBool hasMore = true.obs;
//   RxBool isFetchingMore = false.obs;
//   @override
//   void onInit() {
//     super.onInit();
//     getReminderListApi();
//     scrollController.addListener(() {
//       if (scrollController.position.pixels >=
//           scrollController.position.maxScrollExtent - 200) {
//         if (hasMore.value && !isFetchingMore.value) {
//           getReminderListApi(isLoadMore: true,);
//         }
//       }
//     });
//   }

//   //  DAYS BINARY CONVERTER
//   List<String> getDayNamesFromDynamic(dynamic daysValue) {
//     if (daysValue == null) return [];
//     int value = 0;
//     if (daysValue is int) {
//       value = daysValue;
//     } else if (daysValue is String) {
//       value = int.tryParse(daysValue) ?? 0;
//     } else {
//       value = 0;
//     }
//     final dayMap = {
//       1: "Sunday",
//       2: "Monday",
//       4: "Tuesday",
//       8: "Wednesday",
//       16: "Thursday",
//       32: "Friday",
//       64: "Saturday",
//     };

//     List<String> selectedDays = [];

//     dayMap.forEach((bit, dayName) {
//       if ((value & bit) != 0) {
//         selectedDays.add(dayName);
//       }
//     });

//     return selectedDays;
//   }

//   // API CALL WITH PAGINATION
//   Future<void> getReminderListApi({
//     bool isLoadMore = false,
//     bool isRefresh = false,
//   }) async {
//     if (isLoadMore) {
//       if (!hasMore.value) return;
//       isFetchingMore.value = true;
//       page++;
//     } else {
//       if (isRefresh) {
//         allReminderList.clear();
//       }
//       isLoading.value = true;
//       page = 1;
//     }

//     try {
//       final Map res = await ApiService.getReminderListApi(page, limit);
//       if (res["success"] == true) {
//         final List dataList = res["data"] ?? [];
//         final List<AllReminderList> fetchedList = dataList
//             .map((e) => AllReminderList.fromJson(e))
//             .toList();
//         allReminderList.addAll(fetchedList);
//         hasMore.value = fetchedList.length == limit;
//       } else {
//         AppLogger.logD("Failed to fetch reminder list: ${res['msg']}");
//       }
//     } catch (e) {
//       AppLogger.logD("Error fetching reminder list: $e");
//     } finally {
//       isLoading.value = false;
//       isFetchingMore.value = false;
//     }
//   }

//   ///////////////////////////////////////Toggle switch
//   void toggleSwitch(int id, bool val) async {
//     try {
//       int index = allReminderList.indexWhere((element) => element.id == id);
//       if (index == -1) {
//         AppLogger.logD("Item with id $id not found in list");
//         return;
//       }
//       // Local update
//       allReminderList[index].isActive = val;
//       allReminderList.refresh();

//       // API update
//       await getReminderActiveDeactiveApi(id);

//       // // Refresh entire list after update
//     } catch (e) {
//       AppLogger.logD("Error in toggleSwitch: $e");
//     }
//   }

//   //apiiii
//   getReminderActiveDeactiveApi(id) async {
//     try {
//       isLoading.value = true;
//       final Map<String, dynamic> rawData = {'id': id};
//       final Map res = await ApiService.reminderStatusAPi(rawData);
//       if (res["success"] == true) {
//         AppLogger.logD("Updated the status $id");
//         await getReminderListApi();
//       } else {
//         AppLogger.logD("Failed to fetch Reminder title list  ${res['msg']}");
//       }
//     } catch (e) {
//       AppLogger.logD("Error fetching gender list: $e");
//     } finally {
//       isLoading.value = false;
//     }
//   }

//   ////Delete  Api
//   getReminderDeleteApi(id) async {
//     try {
//       isLoading.value = true;
//       final Map<String, dynamic> rawData = {'id': id};
//       final Map res = await ApiService.reminderDeleteAPi(rawData);
//       if (res["success"] == true) {
//         getReminderListApi();
//         AppLogger.logD("Delete the status $id");
//       } else {
//         AppLogger.logD("Failed to fetch Reminder title list  ${res['msg']}");
//       }
//     } catch (e) {
//       AppLogger.logD("Error fetching gender list: $e");
//     } finally {
//       isLoading.value = false;
//     }
//   }

//   void resetData() {
//     AppLogger.logD("Reset Data");
//     isLoading.value = false; // Observable boolean
//     hasMore.value = true; // Observable boolean
//     page = 1; // Observable page counter
//   }
// }
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:step_app/logger/app_logger.dart';
import 'package:step_app/networking/api_service.dart';
import 'package:step_app/screens/set_reminder_module/models/reminder_list_model.dart';

class ReminderController extends GetxController {
  RxBool isLoading = false.obs;
  RxBool isSwitched = false.obs;
  RxList<AllReminderList> allReminderList = <AllReminderList>[].obs;
  final ScrollController scrollController = ScrollController();

  int page = 1;
  int limit = 10;
  RxBool hasMore = true.obs;
  RxBool isFetchingMore = false.obs;

  @override
  void onInit() {
    super.onInit();
    getReminderListApi();
    scrollController.addListener(() {
      if (scrollController.position.pixels >=
              scrollController.position.maxScrollExtent - 200 &&
          hasMore.value &&
          !isFetchingMore.value) {
        getReminderListApi(isLoadMore: true);
      }
    });
  }

  //  DAYS BINARY CONVERTER
  List<String> getDayNamesFromDynamic(dynamic daysValue) {
    if (daysValue == null) return [];
    int value = 0;
    if (daysValue is int) {
      value = daysValue;
    } else if (daysValue is String) {
      value = int.tryParse(daysValue) ?? 0;
    } else {
      value = 0;
    }
    final dayMap = {
      1: "Sunday",
      2: "Monday",
      4: "Tuesday",
      8: "Wednesday",
      16: "Thursday",
      32: "Friday",
      64: "Saturday",
    };

    List<String> selectedDays = [];

    dayMap.forEach((bit, dayName) {
      if ((value & bit) != 0) {
        selectedDays.add(dayName);
      }
    });

    return selectedDays;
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
      allReminderList.clear();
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

      await getReminderActiveDeactiveApi(id);
    } catch (e) {
      AppLogger.logD("Error in toggleSwitch: \$e");
    }
  }

  Future<void> getReminderActiveDeactiveApi(int id) async {
    try {
      isLoading.value = true;
      final Map<String, dynamic> rawData = {'id': id};
      final Map res = await ApiService.reminderStatusAPi(rawData);
      if (res["success"] == true) {
        await getReminderListApi();

        AppLogger.logD("Updated the status \$id");
      } else {
        AppLogger.logD("Failed to update status: \${res['msg']}");
      }
    } catch (e) {
      AppLogger.logD("Error updating status: \$e");
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> getReminderDeleteApi(int id) async {
    try {
      isLoading.value = true;
      final Map<String, dynamic> rawData = {'id': id};
      final Map res = await ApiService.reminderDeleteAPi(rawData);
      if (res["success"] == true) {
        await getReminderListApi();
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
