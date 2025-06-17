import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:step_app/logger/app_logger.dart';
import 'package:step_app/networking/api_service.dart';
import 'package:step_app/routes/app_routes.dart';
import 'package:step_app/screens/set_reminder_module/models/days_reminder_model.dart';
import 'package:step_app/screens/set_reminder_module/models/get_reminder_by_id_model.dart';
import 'package:step_app/screens/set_reminder_module/models/reminder_message_list_model.dart';
import 'package:step_app/screens/set_reminder_module/models/reminder_titles_model.dart';
import 'package:step_app/screens/set_reminder_module/models/repeat_reminder_model.dart';
import 'package:step_app/utilities/app_notifier.dart';

class EditReminderController extends GetxController {
  RxBool isLoading = false.obs;
  RxBool isButtonLoading = false.obs;
  int id = 0;
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  newReminderApis() {
    // isLoading.value = true;
    getReminderTitleListApi();
    getDaysSelectApi();
    getRepeatReminderListApi();
    // isLoading.value = false;
  }

Future<void> getReminderById(int id) async {
  try {
    isLoading.value = true;

    final res = await ApiService.getReminderApiById(id);

    if (res["success"] == true && res["data"] is List && res["data"].isNotEmpty) {
      final Map<String, dynamic> data = res["data"][0];
      final reminder = GetReminderById.fromJson(data);

      await _setReminderTitle(reminder);
      await _setReminderMessage(reminder);
      _setTimeFromString(reminder.time ?? "");
      _setRepeatReminder(reminder.repetition);
      _setDaysFromSelected(reminder.selectedDays ?? []);

      update();
    } else {
      AppLogger.logD("API failed: ${res["msg"]}");
    }
  } catch (e) {
    AppLogger.logD("Error in getReminderById: $e");
  } finally {
    isLoading.value = false;
  }
}

//////////////////////
Future<void> _setReminderTitle(GetReminderById reminder) async {
  final matchedTitle = reminderTitleList.firstWhereOrNull(
    (e) => e.id == reminder.titleId,
  );
  if (matchedTitle != null) {
    selectReminderType.value = matchedTitle;
    typecontroller.text = matchedTitle.title ?? "";

    if (matchedTitle.id == 1) {
      isOtherSelected.value = true;
      messageController.text = reminder.title ?? "";
    } else {
      isOtherSelected.value = false;
    }
  }
}
Future<void> _setReminderMessage(GetReminderById reminder) async {
  await getReminderMessageListApi(reminder.titleId ?? 0);

  if (selectReminderType.value?.id == 1) {
    // For 'Other' title
    otherMessageController.text = reminder.message ?? "";
  } else {
    final matchedMessage = messageTypesList.firstWhereOrNull(
      (e) => e.id == reminder.messageId,
    );
    if (matchedMessage != null) {
      selectMessageType.value = matchedMessage;
      messageController.text = matchedMessage.message ?? "";
    }
  }
}

void _setTimeFromString(String timeStr) {
  timeController.text = timeStr;

  if (timeStr.isNotEmpty) {
    final parts = timeStr.split(" ");
    if (parts.length == 2) {
      final timeParts = parts[0].split(":");
      if (timeParts.length == 2) {
        selectedHour.value = int.tryParse(timeParts[0]) ?? 1;
        selectedMinute.value = int.tryParse(timeParts[1]) ?? 0;
        selectedPeriod.value = parts[1];
      }
    }
  }
}

void _setRepeatReminder(String? repetition) {
  final int? repeatInMinutes = int.tryParse(repetition ?? '');

  if (repeatInMinutes == null) return;

  final matchedRepeat = repeatReminderList.firstWhereOrNull(
    (e) => e.minutes == repeatInMinutes,
  );

  if (matchedRepeat != null) {
    selectRepeatType.value = matchedRepeat;
    repeatController.text = matchedRepeat.description ?? "";
  }
}

void _setDaysFromSelected(List<dynamic> days) {
  if (days.isEmpty) {
    selectedDefaultDays = null;
    selectedCustomDays.clear();
    selectDaysController.clear();
    return;
  }

  final customMatch = customValues
      .where((e) => days.contains(e.day?.substring(0, 1))) // Match "M", "T" etc.
      .toList();

  if (customMatch.length == days.length) {
    selectedDefaultDays = "Custom";
    selectedCustomDays = customMatch.map((e) => e.value ?? 0).toList();
  } else {
    selectedDefaultDays = days.join(", ");
    selectedCustomDays.clear();
  }

  selectDaysController.text = repeatSummary;
}

  // Future<void> getReminderById(int id) async {
  //   final res = await ApiService.getReminderApiById(id);

  //   if (res["success"] == true &&
  //       res["data"] is List &&
  //       res["data"].isNotEmpty) {
  //     final Map<String, dynamic> data = res["data"][0];
  //     final reminder = GetReminderById.fromJson(data);

  //     selectReminderType.value = reminderTitleList.firstWhereOrNull(
  //       (e) => e.id == reminder.titleId,
  //     );
  //     await getReminderMessageListApi(reminder.titleId ?? 0);

  //     if (selectReminderType.value?.id == 1) {
  //       otherMessageController.text = reminder.title ?? "";
  //       messageController.text = reminder.message ?? "";
  //     } else {
  //       selectMessageType.value = messageTypesList.firstWhereOrNull(
  //         (e) => e.id == reminder.messageId,
  //       );
  //     }

  //     setTimeFromString(reminder.time ?? "");
  //     selectRepeatType.value = repeatReminderList.firstWhereOrNull(
  //       (e) => e.minutes == reminder.repetition,
  //     );
  //     setDaysFromSelectedDays(reminder.selectedDays ?? []);
  //     await newReminderApis();
  //     update();
  //   } else {
  //     AppLogger.logD("Invalid response: ${res["data"]}");
  //   }
  // }




  void setDaysFromSelectedDays(List<String> selectedDaysList) {
    if (selectedDaysList.isEmpty) {
      selectedDefaultDays = null;
      selectedCustomDays.clear();
    } else {
      // Check if first day is matching any default day
      if (defaultValues.any((e) => e.days == selectedDaysList.first)) {
        selectedDefaultDays = selectedDaysList.first;
        selectedCustomDays.clear();
      } else {
        selectedDefaultDays = "Custom";
        selectedCustomDays = selectedDaysList
            .map((e) {
              return customValuesMap.entries
                  .firstWhere(
                    (entry) => entry.value == e,
                    orElse: () => MapEntry(0, ""),
                  )
                  .key;
            })
            .where((e) => e != 0)
            .toList();
      }
    }
    update();
  }

  void setTimeFromString(String timeString) {
    if (timeString.isEmpty) return;

    final parts = timeString.split(" ");
    if (parts.length != 2) return;

    final hm = parts[0].split(":");
    final period = parts[1];

    selectedHour.value = int.tryParse(hm[0]) ?? 1;
    selectedMinute.value = int.tryParse(hm[1]) ?? 0;
    selectedPeriod.value = period;
  }

  //******************* Reminder Type **************//
  final GlobalKey typeGlobalKey = GlobalKey();
  final TextEditingController typecontroller = TextEditingController();

  RxList<ReminderTitlesList> reminderTitleList = <ReminderTitlesList>[].obs;
  Rx<ReminderTitlesList?> selectReminderType = Rx<ReminderTitlesList?>(null);

  getReminderTitleListApi() async {
    try {
      isLoading.value = true;
      final Map res = await ApiService.reminderTitlesApi();
      if (res["success"] == true) {
        final List dataList = res["data"] ?? [];
        final List<ReminderTitlesList> extractedList = dataList
            .map((e) => ReminderTitlesList.fromJson(e))
            .toList();
        reminderTitleList.assignAll(extractedList);
        getReminderMessageListApi(selectReminderType.value?.id ?? 0);
      } else {
        AppLogger.logD("Failed to fetch Reminder title list  ${res['msg']}");
      }
    } catch (e) {
      AppLogger.logD("Error fetching gender list: $e");
    } finally {
      isLoading.value = false;
    }
  }

  String? get selectedIcon => selectReminderType.value?.iconUrl;

  //******************* Message Type **************//

  final GlobalKey messageGlobalKey = GlobalKey();
  final TextEditingController messageController = TextEditingController();
  final TextEditingController otherMessageController = TextEditingController();
  RxBool isOtherSelected = false.obs;

  // reminderMessages(int id)

  RxList<ReminderMessageList> messageTypesList = <ReminderMessageList>[].obs;
  Rx<ReminderMessageList?> selectMessageType = Rx<ReminderMessageList?>(null);
  getReminderMessageListApi(id) async {
    try {
      isLoading.value = true;
      final Map res = await ApiService.reminderMessages(id);
      if (res["success"] == true) {
        final List dataList = res["data"] ?? [];
        final List<ReminderMessageList> extractedList = dataList
            .map((e) => ReminderMessageList.fromJson(e))
            .toList();
        messageTypesList.assignAll(extractedList);
      } else {
        AppLogger.logD("Failed to fetch Reminder Message list  ${res['msg']}");
      }
    } catch (e) {
      AppLogger.logD("Error fetching gender list: $e");
    } finally {
      isLoading.value = false;
    }
  }

  //******************* Time Type **************//

  final TextEditingController timeController = TextEditingController();

  RxInt selectedHour = 1.obs;
  RxInt selectedMinute = 0.obs;
  RxString selectedPeriod = 'AM'.obs;

  String get formattedTime {
    final hourStr = selectedHour.value.toString().padLeft(2, '0');
    final minuteStr = selectedMinute.value.toString().padLeft(2, '0');
    return '$hourStr:$minuteStr ${selectedPeriod.value}';
  }

  void setTime(int hour, int minute, String period) {
    selectedHour.value = hour;
    selectedMinute.value = minute;
    selectedPeriod.value = period;
  }

  //******************************************************Select Days */
  final GlobalKey daysGlobalKey = GlobalKey();
  final TextEditingController selectDaysController = TextEditingController();

  DaysReminderModel? daysReminderModel;

  // For default selections
  List<DefaultValues> defaultValues = [];
  List<CustomValues> customValues = [];

  // Selection variables
  String? selectedDefaultDays;
  List<int> selectedCustomDays = [];

  Map<int, String> customValuesMap = {};

  String get repeatSummary {
    if (selectedDefaultDays != null && selectedDefaultDays != "Custom") {
      return selectedDefaultDays!;
    } else {
      if (selectedCustomDays.isEmpty) return "No days selected";
      List<String> dayNames = selectedCustomDays
          .map((e) => customValuesMap[e] ?? "")
          .toList();
      return dayNames.join(", ");
    }
  }

  Future<void> getDaysSelectApi() async {
    try {
      isLoading.value = true;
      final Map res = await ApiService.reminderDaysApi();

      if (res["success"] == true) {
        daysReminderModel = DaysReminderModel.fromJson(res);

        defaultValues =
            daysReminderModel?.daysReminderList?.defaultValues ?? [];
        customValues = daysReminderModel?.daysReminderList?.customValues ?? [];

        customValuesMap = {
          for (var item in customValues)
            if (item.value != null && item.day != null) item.value!: item.day!,
        };

        // Default first time selection
        selectedDefaultDays = defaultValues.isNotEmpty
            ? defaultValues[0].days
            : null;
      }
    } catch (e) {
      AppLogger.logD("Error fetching days: $e");
    } finally {
      isLoading.value = false;
      update();
    }
  }

  int get daysValueForApi {
    if (selectedDefaultDays != null && selectedDefaultDays != "Custom") {
      /// find default value from defaultValues list
      final match = defaultValues.firstWhereOrNull(
        (element) => element.days == selectedDefaultDays,
      );
      return match?.value ?? 0;
    } else {
      if (selectedCustomDays.isEmpty) return 0;
      return selectedCustomDays.reduce((a, b) => a + b);
    }
  }

  void toggleCustomDay(int value) {
    if (selectedCustomDays.contains(value)) {
      selectedCustomDays.remove(value);
    } else {
      selectedCustomDays.add(value);
    }
    update();
  }

  void setDefaultSelected(String? days) {
    selectedDefaultDays = days;
    if (days != "Custom") {
      selectedCustomDays.clear();
    }
    update();
  }

  //******************************Repeat Reminder Api  */
  final GlobalKey repeatGlobalKey = GlobalKey();
  final TextEditingController repeatController = TextEditingController();
  RxList<RepeatReminderList> repeatReminderList = <RepeatReminderList>[].obs;
  Rx<RepeatReminderList?> selectRepeatType = Rx<RepeatReminderList?>(null);

  getRepeatReminderListApi() async {
    try {
      isLoading.value = true;
      final Map res = await ApiService.reminderRepetitionApi();
      if (res["success"] == true) {
        final List dataList = res["data"] ?? [];
        final List<RepeatReminderList> extractedList = dataList
            .map((e) => RepeatReminderList.fromJson(e))
            .toList();
        repeatReminderList.assignAll(extractedList);
      } else {
        AppLogger.logD("Failed to fetch Repeat Reminder list  ${res['msg']}");
      }
    } catch (e) {
      AppLogger.logD("Error fetching gender list: $e");
    } finally {
      isLoading.value = false;
    }
  }

  // *********************************** Add Reminder Api ************************//

  Future<void> saveReminderApi(id) async {
    try {
      isButtonLoading.value = true;

      final Map<String, dynamic> rawData = {
        'id': id,
        "title_id": selectReminderType.value?.id ?? 0,
        // 1, // 1 to 5
        "message_id": selectReminderType.value?.id == 1
            ? 1
            : selectMessageType.value?.id ?? 0,
        // selectMessageType.value?.id ?? 0,
        // 1, //1 to 17
        "custom_title": selectReminderType.value?.id == 1
            ? otherMessageController.text
            : null,
        // "Other", // null or empty only if title_id is not 1
        "custom_message": selectReminderType.value?.id == 1
            ? otherMessageController.text
            : null,
        // "Message for other", // null or empty only if message_id is not 1
        "time": formattedTime,
        "repetition_minutes":
            selectRepeatType.value?.minutes ?? 0, // 0, 30, 60, 120
        "days_value": daysValueForApi, //1 to 127
      };

      AppLogger.logD("Raw Data: $rawData");

      final Map res = await ApiService.saveReminder(rawData);

      AppLogger.logD(" resresres Raw Data: $res");
      if (res["success"]) {
        AppNotifier.showSuccessSnackBar(message: res["msg"]);
        Routes.reminderScreen();
      } else {
        AppLogger.logD(res["msg"]);
      }
    } catch (e) {
      AppLogger.logD("Error sending data: $e");
    } finally {
      isButtonLoading.value = false;
    }
  }
}
