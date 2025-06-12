class RepeatReminderModel {
  bool? success;
  int? status;
  String? msg;
  int? epoch;
  List<RepeatReminderList>? repeatReminderList;

  RepeatReminderModel(
      {this.success,
      this.status,
      this.msg,
      this.epoch,
      this.repeatReminderList});

  RepeatReminderModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    status = json['status'];
    msg = json['msg'];
    epoch = json['epoch'];
    if (json['repeat_reminder_list'] != null) {
      repeatReminderList = <RepeatReminderList>[];
      json['repeat_reminder_list'].forEach((v) {
        repeatReminderList!.add(new RepeatReminderList.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['success'] = this.success;
    data['status'] = this.status;
    data['msg'] = this.msg;
    data['epoch'] = this.epoch;
    if (this.repeatReminderList != null) {
      data['repeat_reminder_list'] =
          this.repeatReminderList!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class RepeatReminderList {
  int? id;
  String? description;
  int? minutes;

  RepeatReminderList({this.id, this.description, this.minutes});

  RepeatReminderList.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    description = json['description'];
    minutes = json['minutes'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['description'] = this.description;
    data['minutes'] = this.minutes;
    return data;
  }
}
