class StepWalletHistoryModel {
  bool? success;
  int? status;
  String? msg;
  int? epoch;
  Data? data;

  StepWalletHistoryModel({this.success, this.status, this.msg, this.epoch, this.data});

  StepWalletHistoryModel.fromJson(Map<String, dynamic> json) {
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
  String? usdAmount;
  String? type;
  String? status;
  String? requestedDate;
  String? requestedTime;
  String? approvedDate;
  String? approvedTime;

  History(
      {this.id,
        this.userId,
        this.usdAmount,
        this.type,
        this.status,
        this.requestedDate,
        this.requestedTime,
        this.approvedDate,
        this.approvedTime});

  History.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    userId = json['user_id'];
    usdAmount = json['usd_amount'];
    type = json['type'];
    status = json['status'];
    requestedDate = json['requested_date'];
    requestedTime = json['requested_time'];
    approvedDate = json['approved_date'];
    approvedTime = json['approved_time'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['user_id'] = this.userId;
    data['usd_amount'] = this.usdAmount;
    data['type'] = this.type;
    data['status'] = this.status;
    data['requested_date'] = this.requestedDate;
    data['requested_time'] = this.requestedTime;
    data['approved_date'] = this.approvedDate;
    data['approved_time'] = this.approvedTime;
    return data;
  }
}
