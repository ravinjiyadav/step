// ignore_for_file: prefer_collection_literals, unnecessary_new, unnecessary_this

class StartWalkModel {
  bool? success;
  int? status;
  String? msg;
  int? epoch;
  Data? data;

  StartWalkModel({this.success, this.status, this.msg, this.epoch, this.data});

  StartWalkModel.fromJson(Map<String, dynamic> json) {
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
  int? walkId;
  int? remainingDuration;

  Data({this.walkId, this.remainingDuration});

  Data.fromJson(Map<String, dynamic> json) {
    walkId = json['walkId'];
    remainingDuration = json['remainingDuration'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['walkId'] = this.walkId;
    data['remainingDuration'] = this.remainingDuration;
    return data;
  }
}
