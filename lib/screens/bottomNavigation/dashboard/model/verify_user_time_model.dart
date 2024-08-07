// ignore_for_file: unnecessary_this, unnecessary_new, prefer_collection_literals

class VerifyUserTimeModel {
  bool? success;
  int? status;
  String? msg;
  int? epoch;
  Data? data;

  VerifyUserTimeModel(
      {this.success, this.status, this.msg, this.epoch, this.data});

  VerifyUserTimeModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    status = json['status'];
    msg = json['msg'];
    epoch = json['epoch'];
    data = json['data'] != null ? new Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['success'] = this.success;
    data['status'] = this.status;
    data['msg'] = this.msg;
    data['epoch'] = this.epoch;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class Data {
  bool? timezone;
  bool? epoch;

  Data({this.timezone, this.epoch});

  Data.fromJson(Map<String, dynamic> json) {
    timezone = json['timezone'];
    epoch = json['epoch'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['timezone'] = this.timezone;
    data['epoch'] = this.epoch;
    return data;
  }
}
