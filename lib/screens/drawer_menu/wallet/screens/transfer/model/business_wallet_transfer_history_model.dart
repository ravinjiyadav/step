class BusinessWalletTransferHistoryModel {
  bool? success;
  int? status;
  String? msg;
  int? epoch;
  Data? data;

  BusinessWalletTransferHistoryModel(
      {this.success, this.status, this.msg, this.epoch, this.data});

  BusinessWalletTransferHistoryModel.fromJson(Map<String, dynamic> json) {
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
  List<History>? history;

  Data({this.currentPage, this.userId, this.history});

  Data.fromJson(Map<String, dynamic> json) {
    currentPage = json['currentPage'];
    userId = json['user_id'];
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
    data['user_id'] = this.userId;
    if (this.history != null) {
      data['history'] = this.history!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class History {
  String? transferAmount;
  String? transferDate;

  History({this.transferAmount, this.transferDate});

  History.fromJson(Map<String, dynamic> json) {
    transferAmount = json['transfer_amount'];
    transferDate = json['transfer_date'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['transfer_amount'] = this.transferAmount;
    data['transfer_date'] = this.transferDate;
    return data;
  }
}
