// ignore_for_file: prefer_collection_literals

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
  int? currentPage;
  List<NftHistory>? history;

  Data({this.currentPage, this.history});

  Data.fromJson(Map<String, dynamic> json) {
    currentPage = json['currentPage'];
    if (json['history'] != null) {
      history = <NftHistory>[];
      json['history'].forEach((v) {
        history!.add(NftHistory.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['currentPage'] = currentPage;
    if (history != null) {
      data['history'] = history!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class NftHistory {
  String? amountUsd;
  String? amountMnt;
  String? investmentDate;
  String? expiryDate;
  String? coinName;
  String? creditUsed;

  NftHistory(
      {this.amountUsd, this.amountMnt, this.investmentDate, this.expiryDate
      
      , this.coinName
      });

  NftHistory.fromJson(Map<String, dynamic> json) {
    amountUsd = json['amount_usd'];
    amountMnt = json['amount_mnt'];
    investmentDate = json['investment_date'];
    expiryDate = json['expiry_date'];
    coinName = json['coinname'];
    creditUsed = json['credit_used'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['amount_usd'] = amountUsd;
    data['amount_mnt'] = amountMnt;
    data['investment_date'] = investmentDate;
    data['expiry_date'] = expiryDate;
    data['coinname'] = coinName;
    data['credit_used'] = creditUsed;
    return data;
  }
}
