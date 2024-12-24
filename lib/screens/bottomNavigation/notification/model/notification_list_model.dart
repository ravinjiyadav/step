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
        data!.add(new Data.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['success'] = this.success;
    data['status'] = this.status;
    data['msg'] = this.msg;
    data['epoch'] = this.epoch;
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
        users!.add(new Users.fromJson(v));
      });
    }
    date = json['date'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['_id'] = this.sId;
    data['notifi_title'] = this.notifiTitle;
    data['notifi_description'] = this.notifiDescription;
    if (this.users != null) {
      data['users'] = this.users!.map((v) => v.toJson()).toList();
    }
    data['date'] = this.date;
    return data;
  }
}

class Users {
  int? id;
  String? readDate;
  String? sId;

  Users({this.id, this.readDate, this.sId});

  Users.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    readDate = json['read_date'];
    sId = json['_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['read_date'] = this.readDate;
    data['_id'] = this.sId;
    return data;
  }
}
