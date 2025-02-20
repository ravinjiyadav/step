// ignore_for_file: prefer_collection_literals

class PhoneOtpModel {
  bool? success;
  int? status;
  String? msg;
  int? epoch;
  List<Data>? data;

  PhoneOtpModel({this.success, this.status, this.msg, this.epoch, this.data});

  PhoneOtpModel.fromJson(Map json) {
    success = json['success'];
    status = json['status'];
    msg = json['msg'];
    epoch = json['epoch'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add( Data.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data =  Map<String, dynamic>();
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
  String? orderId;
  String? countryCode;
  String? phone;
  bool? phoneVerified;

  Data({this.orderId, this.countryCode, this.phone, this.phoneVerified});

  Data.fromJson(Map<String, dynamic> json) {
    orderId = json['orderId'];
    countryCode = json['countryCode'];
    phone = json['phone'];
    phoneVerified = json['phoneVerified'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['orderId'] = orderId;
    data['countryCode'] = countryCode;
    data['phone'] = phone;
    data['phoneVerified'] = phoneVerified;
    return data;
  }
}
