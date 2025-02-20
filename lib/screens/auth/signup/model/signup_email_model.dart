// ignore_for_file: prefer_collection_literals

class SignupEmailModel {
  bool? success;
  int? status;
  String? msg;
  int? epoch;
  List<Data>? data;

  SignupEmailModel(
      {this.success, this.status, this.msg, this.epoch, this.data});

  SignupEmailModel.fromJson(Map json) {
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
  String? token;
  bool? emailVerified;

  Data({this.token, this.emailVerified});

  Data.fromJson(Map<String, dynamic> json) {
    token = json['token'];
    emailVerified = json['emailVerified'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['token'] = token;
    data['emailVerified'] = emailVerified;
    return data;
  }
}
