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
    data = json['data'] != null ? new BusinessDetails.fromJson(json['data']) : null;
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

class BusinessDetails {
  String? heading;
  String? content;
  String? businessWalletBalance;

  BusinessDetails({this.heading, this.content, this.businessWalletBalance});

  BusinessDetails.fromJson(Map<String, dynamic> json) {
    heading = json['heading'];
    content = json['content'];
    businessWalletBalance = json['business_wallet_balance'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['heading'] = this.heading;
    data['content'] = this.content;
    data['business_wallet_balance'] = this.businessWalletBalance;
    return data;
  }
}
