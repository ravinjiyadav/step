// ignore_for_file: prefer_collection_literals

class NotificationListModel {
  bool? success;
  int? status;
  String? msg;
  int? epoch;
  List<Data>? data;

  NotificationListModel(
      {this.success, this.status, this.msg, this.epoch, this.data});

  NotificationListModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    status = json['status'];
    msg = json['msg'];
    epoch = json['epoch'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(Data.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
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

class Data {
  String? sId;
  String? notifiTitle;
  String? notifiDescription;
  List<Users>? users;
  String? date;

  Data(
      {this.sId,
        this.notifiTitle,
        this.notifiDescription,
        this.users,
        this.date});

  Data.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    notifiTitle = json['notifi_title'];
    notifiDescription = json['notifi_description'];
    if (json['users'] != null) {
      users = <Users>[];
      json['users'].forEach((v) {
        users!.add(Users.fromJson(v));
      });
    }
    date = json['date'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['_id'] = sId;
    data['notifi_title'] = notifiTitle;
    data['notifi_description'] = notifiDescription;
    if (users != null) {
      data['users'] = users!.map((v) => v.toJson()).toList();
    }
    data['date'] = date;
    return data;
  }
}

class Users {
  String? readDate;
  int? sId;

  Users({ this.readDate, this.sId});

  Users.fromJson(Map<String, dynamic> json) {
    readDate = json['read_date'];
    sId = json['_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['read_date'] = readDate;
    data['_id'] = sId;
    return data;
  }
}
