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
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['amount_usd'] = this.amountUsd;
    data['validity'] = this.validity;
    data['reward_percent'] = this.rewardPercent;
    data['category_name'] = this.categoryName;
    data['max_steps'] = this.maxSteps;
    data['amount_mnt'] = this.amountMnt;
    return data;
  }
}
