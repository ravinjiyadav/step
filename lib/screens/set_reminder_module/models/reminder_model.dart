class ReminderScreenModel {
  bool? success;
  int? status;
  String? msg;
  int? epoch;
  List<ReminderScreenList>? reminderScreen;

  ReminderScreenModel(
      {this.success, this.status, this.msg, this.epoch, this.reminderScreen});

  ReminderScreenModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    status = json['status'];
    msg = json['msg'];
    epoch = json['epoch'];
   if (json['data'] != null && json['data'] is List) {
      reminderScreen = <ReminderScreenList>[];
      json['data'].forEach((v) {
        reminderScreen!.add(ReminderScreenList.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['success'] = success;
    data['status'] = status;
    data['msg'] = msg;
    data['epoch'] = epoch;
    if (reminderScreen != null) {
      data['reminderScreen'] =
          reminderScreen!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class ReminderScreenList {
  String? iconUrl;
  String? time;
  String? title;
  String? message;
  String? imageUrl;

  ReminderScreenList(
      {this.iconUrl, this.time, this.title, this.message, this.imageUrl});

  ReminderScreenList.fromJson(Map<String, dynamic> json) {
    iconUrl = json['icon_url'];
    time = json['time'];
    title = json['title'];
    message = json['message'];
    imageUrl = json['image_url'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['icon_url'] = iconUrl;
    data['time'] = time;
    data['title'] = title;
    data['message'] = message;
    data['image_url'] = imageUrl;
    return data;
  }
}
