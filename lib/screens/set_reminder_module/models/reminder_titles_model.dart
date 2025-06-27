class ReminderTitlesModel {
  bool? success;
  int? status;
  String? msg;
  int? epoch;
  List<ReminderTitlesList>? reminderTitlesList;

  ReminderTitlesModel(
      {this.success,
      this.status,
      this.msg,
      this.epoch,
      this.reminderTitlesList});

  ReminderTitlesModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    status = json['status'];
    msg = json['msg'];
    epoch = json['epoch'];
    if (json['reminder_titles_list'] != null) {
      reminderTitlesList = <ReminderTitlesList>[];
      json['reminder_titles_list'].forEach((v) {
        reminderTitlesList!.add(new ReminderTitlesList.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['success'] = this.success;
    data['status'] = this.status;
    data['msg'] = this.msg;
    data['epoch'] = this.epoch;
    if (this.reminderTitlesList != null) {
      data['reminder_titles_list'] =
          this.reminderTitlesList!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class ReminderTitlesList {
  int? id;
  String? title;
  String? iconUrl;

  ReminderTitlesList({this.id, this.title, this.iconUrl});

  ReminderTitlesList.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    iconUrl = json['icon_url'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['title'] = this.title;
    data['icon_url'] = this.iconUrl;
    return data;
  }
}
