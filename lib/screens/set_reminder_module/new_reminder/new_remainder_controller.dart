import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:step_app/logger/app_logger.dart';
import 'package:step_app/networking/api_service.dart';
import 'package:step_app/routes/route_name.dart';
import 'package:step_app/screens/set_reminder_module/models/days_reminder_model.dart';
import 'package:step_app/screens/set_reminder_module/models/reminder_message_list_model.dart';
import 'package:step_app/screens/set_reminder_module/models/reminder_titles_model.dart';
import 'package:step_app/screens/set_reminder_module/models/repeat_reminder_model.dart';
import 'package:step_app/screens/set_reminder_module/reminder_page/reminder_controller.dart';
import 'package:step_app/utilities/app_notifier.dart';

class NewReminderController extends GetxController {
  RxBool isLoading = false.obs;
  RxBool isButtonLoading = false.obs;
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final ReminderController reminderController = Get.put(ReminderController());
  newReminderApis() {
    isLoading.value = true;
    getReminderTitleListApi();
    getDaysSelectApi();
    getRepeatReminderListApi();
    isLoading.value = false;
  }

  //******************* Reminder Type **************//
  final GlobalKey typeGlobalKey = GlobalKey();
  final TextEditingController typecontroller = TextEditingController();

  RxList<ReminderTitlesList> reminderTitleList = <ReminderTitlesList>[].obs;
  Rx<ReminderTitlesList?> selectReminderType = Rx<ReminderTitlesList?>(null);

  getReminderTitleListApi() async {
    try {
      // isLoading.value = true;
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
      // isLoading.value = false;
    }
  }

  String? get selectedIcon => selectReminderType.value?.iconUrl;

  //******************* Message Type **************//
  RxBool isOtherTitleSelected = false.obs;
  RxBool isOtherMessageSelected = false.obs;

  final GlobalKey messageGlobalKey = GlobalKey();
  final TextEditingController messageController = TextEditingController();
  final TextEditingController otherMessageController = TextEditingController();
  final TextEditingController customTitleController = TextEditingController();
  // RxBool isOtherSelected = false.obs;

  // reminderMessages(int id)

  RxList<ReminderMessageList> messageTypesList = <ReminderMessageList>[].obs;
  Rx<ReminderMessageList?> selectMessageType = Rx<ReminderMessageList?>(null);
  getReminderMessageListApi(id) async {
    try {
      // isLoading.value = true;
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
      // isLoading.value = false;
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
      // isLoading.value = true;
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
      // isLoading.value = false;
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
      Get.back();
    }

    selectDaysController.text = repeatSummary;
    update();
  }

  //******************************Repeat Reminder Api  */
  final GlobalKey repeatGlobalKey = GlobalKey();
  final TextEditingController repeatController = TextEditingController();
  RxList<RepeatReminderList> repeatReminderList = <RepeatReminderList>[].obs;
  Rx<RepeatReminderList?> selectRepeatType = Rx<RepeatReminderList?>(null);

  getRepeatReminderListApi() async {
    try {
      // isLoading.value = true;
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
      // isLoading.value = false;
    }
  }

  // *********************************** Add Reminder Api ************************//

  Future<void> setReminderApi() async {
    try {
      isButtonLoading.value = true;

      final Map<String, dynamic> rawData = {
        "title_id": selectReminderType.value?.id ?? 0,
        // 1, // 1 to 5
        "message_id": selectReminderType.value?.id == 1
            ? 1
            : selectMessageType.value?.id ?? 0,
        // selectMessageType.value?.id ?? 0,
        // 1, //1 to 17
        "custom_title": selectReminderType.value?.id == 1
            ? messageController.text
            : null,
        // "Other", // null or empty only if title_id is not 1
        "custom_message":
            selectReminderType.value?.id == 1 ||
                selectMessageType.value?.id == 1
            ? otherMessageController.text
            : null,
        // "Message for other", // null or empty only if message_id is not 1
        "time": formattedTime,
        "repetition_minutes":
            selectRepeatType.value?.minutes ?? 0, // 0, 30, 60, 120
        "days_value": daysValueForApi, //1 to 127
      };

      AppLogger.logD("Raw Data: $rawData");

      final Map res = await ApiService.addReminder(rawData);

      AppLogger.logD(" resresres Raw Data: $res");
      if (res["success"]) {
        AppNotifier.showSuccessSnackBar(message: res["msg"]);
        Get.back(result: true); // this will return a result
      } else {
        AppLogger.logD(res["msg"]);
      }
    } catch (e) {
      AppLogger.logD("Error sending data: $e");
    } finally {
      isButtonLoading.value = false;
    }
  }

  restData() {
    typecontroller.clear();
    messageController.clear();
    otherMessageController.clear();
    otherMessageController.clear();
    timeController.clear();
    selectDaysController.clear();
    repeatController.clear();
  }
}
