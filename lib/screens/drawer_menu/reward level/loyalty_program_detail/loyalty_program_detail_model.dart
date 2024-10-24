class LoyaltyProgramDetailModel {
  bool? success;
  int? status;
  String? msg;
  int? epoch;
  Data? data;

  LoyaltyProgramDetailModel(
      {this.success, this.status, this.msg, this.epoch, this.data});

  LoyaltyProgramDetailModel.fromJson(Map<String, dynamic> json) {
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
  int? totalCount;
  int? totalPages;
  int? currentPage;
  List<Rows>? rows;

  Data({this.totalCount, this.totalPages, this.currentPage, this.rows});

  Data.fromJson(Map<String, dynamic> json) {
    totalCount = json['totalCount'];
    totalPages = json['totalPages'];
    currentPage = json['currentPage'];
    if (json['rows'] != null) {
      rows = <Rows>[];
      json['rows'].forEach((v) {
        rows!.add(new Rows.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['totalCount'] = this.totalCount;
    data['totalPages'] = this.totalPages;
    data['currentPage'] = this.currentPage;
    if (this.rows != null) {
      data['rows'] = this.rows!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Rows {
  String? amount;
  int? level;
  String? percent;
  String? date;
  String? date2;
  String? uniqueid;

  Rows(
      {this.amount,
        this.level,
        this.percent,
        this.date,
        this.date2,
        this.uniqueid});

  Rows.fromJson(Map<String, dynamic> json) {
    amount = json['amount'];
    level = json['level'];
    percent = json['percent'];
    date = json['date'];
    date2 = json['date2'];
    uniqueid = json['uniqueid'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['amount'] = this.amount;
    data['level'] = this.level;
    data['percent'] = this.percent;
    data['date'] = this.date;
    data['date2'] = this.date2;
    data['uniqueid'] = this.uniqueid;
    return data;
  }
}
