// ignore_for_file: prefer_collection_literals

class BoxDetailModel {
  bool? success;
  int? status;
  String? msg;
  int? epoch;
  Data? data;

  BoxDetailModel({this.success, this.status, this.msg, this.epoch, this.data});

  BoxDetailModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    status = json['status'];
    msg = json['msg'];
    epoch = json['epoch'];
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['success'] = success;
    data['status'] = status;
    data['msg'] = msg;
    data['epoch'] = epoch;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class Data {
  String? amountUsd;
  String? validity;
  String? rewardPercent;
  String? categoryName;
  int? maxSteps;
  String? amountMnt;

  Data(
      {this.amountUsd,
        this.validity,
        this.rewardPercent,
        this.categoryName,
        this.maxSteps,
        this.amountMnt});

  Data.fromJson(Map<String, dynamic> json) {
    amountUsd = json['amount_usd'];
    validity = json['validity'];
    rewardPercent = json['reward_percent'];
    categoryName = json['category_name'];
    maxSteps = json['max_steps'];
    amountMnt = json['amount_mnt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['amount_usd'] = amountUsd;
    data['validity'] = validity;
    data['reward_percent'] = rewardPercent;
    data['category_name'] = categoryName;
    data['max_steps'] = maxSteps;
    data['amount_mnt'] = amountMnt;
    return data;
  }
}
