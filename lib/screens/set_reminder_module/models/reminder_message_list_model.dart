class ReminderMessageModel {
  bool? success;
  int? status;
  String? msg;
  int? epoch;
  List<ReminderMessageList>? reminderMessageList;

  ReminderMessageModel(
      {this.success,
      this.status,
      this.msg,
      this.epoch,
      this.reminderMessageList});

  ReminderMessageModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    status = json['status'];
    msg = json['msg'];
    epoch = json['epoch'];
    if (json['reminder_message_list'] != null) {
      reminderMessageList = <ReminderMessageList>[];
      json['reminder_message_list'].forEach((v) {
        reminderMessageList!.add(ReminderMessageList.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['success'] = success;
    data['status'] = status;
    data['msg'] = msg;
    data['epoch'] = epoch;
    if (reminderMessageList != null) {
      data['reminder_message_list'] =
          reminderMessageList!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class ReminderMessageList {
  int? id;
  String? message;

  ReminderMessageList({this.id, this.message});

  ReminderMessageList.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    message = json['message'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['message'] = message;
    return data;
  }
}
