class SignupMobileModel {
  bool? success;
  int? status;
  String? msg;
  int? epoch;
  List<Data>? data;

  SignupMobileModel(
      {this.success, this.status, this.msg, this.epoch, this.data});

  SignupMobileModel.fromJson(Map json) {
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
  String? token;
  bool? emailVerified;
  String? phone;
  bool? phoneVerified;

  Data({this.token, this.emailVerified, this.phone, this.phoneVerified});

  Data.fromJson(Map<String, dynamic> json) {
    token = json['token'];
    emailVerified = json['emailVerified'];
    phone = json['phone'];
    phoneVerified = json['phoneVerified'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['token'] = this.token;
    data['emailVerified'] = this.emailVerified;
    data['phone'] = this.phone;
    data['phoneVerified'] = this.phoneVerified;
    return data;
  }
}
