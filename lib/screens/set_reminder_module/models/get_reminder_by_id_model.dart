class GetReminderByIdModel {
  bool? success;
  int? status;
  String? msg;
  int? epoch;
  List<GetReminderById>? data;

  GetReminderByIdModel({
    this.success,
    this.status,
    this.msg,
    this.epoch,
    this.data,
  });

  GetReminderByIdModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    status = json['status'];
    msg = json['msg'];
    epoch = json['epoch'];
    if (json['data'] != null) {
      data = <GetReminderById>[];
      json['data'].forEach((v) {
        data!.add(GetReminderById.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['success'] = success;
    data['status'] = status;
    data['msg'] = msg;
    data['epoch'] = epoch;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class GetReminderById {
  int? id;
  int? titleId;
  String? title;
  int? messageId;
  String? message;
  String? days;
  List<String>? selectedDays;
  String? iconUrl;
  String? imageUrl;
  String? time;
  String? repetition;
  int? repetitionId;
  int? daysValue;
  bool? isActive;

  GetReminderById({
    this.id,
    this.titleId,
    this.title,
    this.messageId,
    this.message,
    this.days,
    this.selectedDays,
    this.iconUrl,
    this.imageUrl,
    this.time,
    this.repetition,
    this.repetitionId,
    this.daysValue,
    this.isActive,
  });

  GetReminderById.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    titleId = json['title_id'];
    title = json['custom_title'];
    messageId = json['message_id'];
    message = json['custom_message'];
    days = json['days'];
    selectedDays = json['selected_days'].cast<String>();
    iconUrl = json['icon_url'];
    imageUrl = json['image_url'];
    time = json['time'];
    repetition = json['repetition'];
    repetitionId = json['repetition_id'];
    daysValue = json['days_value'];
    isActive = json['is_active'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['title_id'] = titleId;
    data['title'] = title;
    data['message_id'] = messageId;
    data['message'] = message;
    data['days'] = days;
    data['selected_days'] = selectedDays;
    data['icon_url'] = iconUrl;
    data['image_url'] = imageUrl;
    data['time'] = time;
    data['repetition'] = repetition;
    data['repetition_id'] = repetitionId;
    data['days_value'] = daysValue;
    data['is_active'] = isActive;
    return data;
  }
}
