// ignore_for_file: prefer_collection_literals

class SignupMobileOTPModel {
  bool? success;
  int? status;
  String? msg;
  int? epoch;
  List<Data>? data;

  SignupMobileOTPModel(
      {this.success, this.status, this.msg, this.epoch, this.data});

  SignupMobileOTPModel.fromJson(Map<String, dynamic> json) {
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
  bool? phoneVerified;

  Data({this.token, this.emailVerified, this.phoneVerified});

  Data.fromJson(Map<String, dynamic> json) {
    token = json['token'];
    emailVerified = json['emailVerified'];
    phoneVerified = json['phoneVerified'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['token'] = token;
    data['emailVerified'] = emailVerified;
    data['phoneVerified'] = phoneVerified;
    return data;
  }
}
