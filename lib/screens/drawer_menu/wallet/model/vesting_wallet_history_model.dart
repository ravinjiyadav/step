class VestingWalletHistoryModel {
  bool? success;
  int? status;
  String? msg;
  int? epoch;
  Data? data;

  VestingWalletHistoryModel(
      {this.success, this.status, this.msg, this.epoch, this.data});

  VestingWalletHistoryModel.fromJson(Map<String, dynamic> json) {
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
  List<History>? history;

  Data({this.currentPage, this.history});

  Data.fromJson(Map<String, dynamic> json) {
    currentPage = json['currentPage'];
    if (json['history'] != null) {
      history = <History>[];
      json['history'].forEach((v) {
        history!.add(new History.fromJson(v));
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

class History {
  int? id;
  int? userId;
  String? amount;
  String? transferDate;
  String? transferTime;
  String? type;

  History(
      {this.id,
        this.userId,
        this.amount,
        this.transferDate,
        this.transferTime,
        this.type});

  History.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    userId = json['user_id'];
    amount = json['amount'];
    transferDate = json['transfer_date'];
    transferTime = json['transfer_time'];
    type = json['type'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['user_id'] = this.userId;
    data['amount'] = this.amount;
    data['transfer_date'] = this.transferDate;
    data['transfer_time'] = this.transferTime;
    data['type'] = this.type;
    return data;
  }
}
