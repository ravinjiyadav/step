// ignore_for_file: prefer_collection_literals

class BusinessWalletDetailModel {
  bool? success;
  int? status;
  String? msg;
  int? epoch;
  BusinessDetails? data;

  BusinessWalletDetailModel(
      {this.success, this.status, this.msg, this.epoch, this.data});

  BusinessWalletDetailModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    status = json['status'];
    msg = json['msg'];
    epoch = json['epoch'];
    data = json['data'] != null ? BusinessDetails.fromJson(json['data']) : null;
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

class BusinessDetails {
  String? heading;
  String? content;
  String? businessWalletBalance;
  String? businessCoinBalance;

  BusinessDetails({this.heading, this.content, this.businessWalletBalance,this.businessCoinBalance});

  BusinessDetails.fromJson(Map<String, dynamic> json) {
    heading = json['heading'];
    content = json['content'];
    businessWalletBalance = json['business_wallet_balance'];
    businessCoinBalance = json['businesscoin_balance'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['heading'] = heading;
    data['content'] = content;
    data['business_wallet_balance'] = businessWalletBalance;
    data['businesscoin_balance'] = businessCoinBalance;
    return data;
  }
}
