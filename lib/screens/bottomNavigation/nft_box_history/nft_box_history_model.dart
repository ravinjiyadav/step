class NftBoxHistoryModel {
  bool? success;
  int? status;
  String? msg;
  int? epoch;
  Data? data;

  NftBoxHistoryModel(
      {this.success, this.status, this.msg, this.epoch, this.data});

  NftBoxHistoryModel.fromJson(Map<String, dynamic> json) {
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
  int? currentPage;
  List<NftHistory>? history;

  Data({this.currentPage, this.history});

  Data.fromJson(Map<String, dynamic> json) {
    currentPage = json['currentPage'];
    if (json['history'] != null) {
      history = <NftHistory>[];
      json['history'].forEach((v) {
        history!.add(new NftHistory.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['currentPage'] = this.currentPage;
    if (this.history != null) {
      data['history'] = this.history!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class NftHistory {
  String? amountUsd;
  String? amountMnt;
  String? investmentDate;
  String? expiryDate;

  NftHistory(
      {this.amountUsd, this.amountMnt, this.investmentDate, this.expiryDate});

  NftHistory.fromJson(Map<String, dynamic> json) {
    amountUsd = json['amount_usd'];
    amountMnt = json['amount_mnt'];
    investmentDate = json['investment_date'];
    expiryDate = json['expiry_date'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['amount_usd'] = this.amountUsd;
    data['amount_mnt'] = this.amountMnt;
    data['investment_date'] = this.investmentDate;
    data['expiry_date'] = this.expiryDate;
    return data;
  }
}
