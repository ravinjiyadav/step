// ignore_for_file: prefer_collection_literals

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
    data = json['data'] != null ?  Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data =  Map<String, dynamic>();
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
  List<History>? history;

  Data({this.currentPage, this.history});

  Data.fromJson(Map<String, dynamic> json) {
    currentPage = json['currentPage'];
    if (json['history'] != null) {
      history = <History>[];
      json['history'].forEach((v) {
        history!.add( History.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data =  Map<String, dynamic>();
    data['currentPage'] = currentPage;
    if (history != null) {
      data['history'] = history!.map((v) => v.toJson()).toList();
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
    final Map<String, dynamic> data =  Map<String, dynamic>();
    data['id'] = id;
    data['user_id'] = userId;
    data['amount'] = amount;
    data['transfer_date'] = transferDate;
    data['transfer_time'] = transferTime;
    data['type'] = type;
    return data;
  }
}
