import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:step_app/logger/app_logger.dart';
import 'package:step_app/networking/api_service.dart';
import 'package:step_app/screens/set_reminder_module/models/reminder_message_list_model.dart';
import 'package:step_app/screens/set_reminder_module/models/reminder_titles_model.dart';
import 'package:step_app/screens/set_reminder_module/models/repeat_reminder_model.dart';

enum RepeatType { everyday, weekdays, custom }

class NewReminderController extends GetxController {
  RxBool isLoading = false.obs;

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
        AppLogger.logD("Failed to fetch gender list  ${res['msg']}");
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
        AppLogger.logD("Failed to fetch gender list  ${res['msg']}");
      }
    } catch (e) {
      AppLogger.logD("Error fetching gender list: $e");
    } finally {
      isLoading.value = false;
    }
  }

  //******************* Time Type **************//

  final TextEditingController timeController = TextEditingController();
  var selectedHour = 1.obs;
  var selectedMinute = 5.obs;
  var selectedPeriod = 'AM'.obs;

  String get formattedTime {
    return "${selectedHour.value}h ${selectedMinute.value.toString().padLeft(2, '0')}min ${selectedPeriod.value}";
  }

  void setTime(int hour, int minute, String period) {
    selectedHour.value = hour;
    selectedMinute.value = minute;
    selectedPeriod.value = period;
  }

  //******************************************************Select Days */
  final GlobalKey daysGlobalKey = GlobalKey();
  final TextEditingController selectDaysController = TextEditingController();

  Rx<RepeatType> selectedType = RepeatType.everyday.obs;
  RxSet<int> selectedCustomDays = <int>{}.obs;
  Rx<RepeatType> selectedDayType = RepeatType.everyday.obs;
  RxSet<int> selectedCustomDays1 = <int>{}.obs;

  getDaysSelectApi() async {
    try {
      isLoading.value = true;
      final Map res = await ApiService.reminderDaysApi();
      if (res["success"] == true) {
        final List dataList = res["data"] ?? [];
        final List<ReminderTitlesList> extractedList = dataList
            .map((e) => ReminderTitlesList.fromJson(e))
            .toList();
        reminderTitleList.assignAll(extractedList);
        getReminderMessageListApi(selectReminderType.value?.id ?? 0);
      } else {
        AppLogger.logD("Failed to fetch gender list  ${res['msg']}");
      }
    } catch (e) {
      AppLogger.logD("Error fetching gender list: $e");
    } finally {
      isLoading.value = false;
    }
  }

  String get repeatSummary {
    if (selectedType.value == RepeatType.everyday) {
      return "Everyday";
    } else if (selectedType.value == RepeatType.weekdays) {
      return "Monday to Friday";
    } else if (selectedType.value == RepeatType.custom) {
      if (selectedCustomDays.isEmpty) return "No days selected";
      final selectedNames = selectedCustomDays.toList()..sort();
      return selectedNames.map((e) => _fullDayName(e)).join(", ");
    }
    return "";
  }

  void toggleCustomDay(int index) {
    if (selectedCustomDays.contains(index)) {
      selectedCustomDays.remove(index);
    } else {
      selectedCustomDays.add(index);
    }
  }

  String _fullDayName(int index) {
    const fullNames = [
      'Sunday',
      'Monday',
      'Tuesday',
      'Wednesday',
      'Thursday',
      'Friday',
      'Saturday',
    ];
    return fullNames[index];
  }

  //******************************Repeat  */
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
        AppLogger.logD("Failed to fetch gender list  ${res['msg']}");
      }
    } catch (e) {
      AppLogger.logD("Error fetching gender list: $e");
    } finally {
      isLoading.value = false;
    }
  }
}
