class CreditHistoryModel {
  bool? success;
  int? status;
  String? msg;
  int? epoch;
  Data? data;

  CreditHistoryModel(
      {this.success, this.status, this.msg, this.epoch, this.data});

  CreditHistoryModel.fromJson(Map<String, dynamic> json) {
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
  int? userId;
  List<CreditHistory>? history;

  Data({this.currentPage, this.userId, this.history});

  Data.fromJson(Map<String, dynamic> json) {
    currentPage = json['currentPage'];
    userId = json['user_id'];
    if (json['history'] != null) {
      history = <CreditHistory>[];
      json['history'].forEach((v) {
        history!.add(new CreditHistory.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['currentPage'] = this.currentPage;
    data['user_id'] = this.userId;
    if (this.history != null) {
      data['history'] = this.history!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class CreditHistory {
  int? id;
  String? trxType;
  int? typeid;
  String? sender;
  String? senderWallet;
  String? trxDate;
  String? trxTime;
  String? amount;
  String? orderby;

  CreditHistory(
      {this.id,
      this.trxType,
      this.typeid,
      this.sender,
      this.senderWallet,
      this.trxDate,
      this.trxTime,
      this.amount,
      this.orderby});

  CreditHistory.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    trxType = json['trx_type'];
    typeid = json['typeid'];
    sender = json['sender'];
    senderWallet = json['sender_wallet'];
    trxDate = json['trx_date'];
    trxTime = json['trx_time'];
    amount = json['amount'];
    orderby = json['orderby'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['trx_type'] = this.trxType;
    data['typeid'] = this.typeid;
    data['sender'] = this.sender;
    data['sender_wallet'] = this.senderWallet;
    data['trx_date'] = this.trxDate;
    data['trx_time'] = this.trxTime;
    data['amount'] = this.amount;
    data['orderby'] = this.orderby;
    return data;
  }
}
