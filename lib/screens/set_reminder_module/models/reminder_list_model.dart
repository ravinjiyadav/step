class ReminderListModel {
  bool? success;
  int? status;
  String? msg;
  int? epoch;
  List<AllReminderList>? allReminderList;

  ReminderListModel(
      {this.success, this.status, this.msg, this.epoch, this.allReminderList});

  ReminderListModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    status = json['status'];
    msg = json['msg'];
    epoch = json['epoch'];
    if (json['all_reminder_list'] != null) {
      allReminderList = <AllReminderList>[];
      json['all_reminder_list'].forEach((v) {
        allReminderList!.add(AllReminderList.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['success'] = success;
    data['status'] = status;
    data['msg'] = msg;
    data['epoch'] = epoch;
    if (allReminderList != null) {
      data['all_reminder_list'] =
          allReminderList!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class AllReminderList {
  int? id;
  String? title;
  String? message;
  String? days;
  String? enabledIconUrl;
  String? disabledIconUrl;
  String? time;
  int? repetitionMinutes;
  int? daysValue;
  bool? isActive;
  List<String>? selectedDays;

  AllReminderList(
      {this.id,
      this.title,
      this.message,
      this.days,
      this.time,
      this.repetitionMinutes,
      this.daysValue,
      this.isActive,
      this.selectedDays});

  AllReminderList.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    message = json['message'];
    days = json['days'];
    enabledIconUrl = json['enabled_icon_url'];
    disabledIconUrl = json['disabled_icon_url'];
    time = json['time'];
    repetitionMinutes = json['repetition_minutes'];
    daysValue = json['days_value'];
    isActive = json['is_active'];
    selectedDays = json['selected_days'].cast<String>();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['title'] = title;
    data['message'] = message;
    data['days'] = days;
    data['enabled_icon_url'] = enabledIconUrl;
    data['disabled_icon_url'] = disabledIconUrl;
    data['time'] = time;
    data['repetition_minutes'] = repetitionMinutes;
    data['days_value'] = daysValue;
    data['is_active'] = isActive;
    data['selected_days'] = selectedDays;
    return data;
  }
}
