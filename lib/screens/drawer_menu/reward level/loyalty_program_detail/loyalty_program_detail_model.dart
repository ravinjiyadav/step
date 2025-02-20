// ignore_for_file: prefer_collection_literals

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
    data['totalCount'] = totalCount;
    data['totalPages'] = totalPages;
    data['currentPage'] = currentPage;
    if (rows != null) {
      data['rows'] = rows!.map((v) => v.toJson()).toList();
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
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['amount'] = amount;
    data['level'] = level;
    data['percent'] = percent;
    data['date'] = date;
    data['date2'] = date2;
    data['uniqueid'] = uniqueid;
    return data;
  }
}
