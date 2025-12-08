// ignore_for_file: prefer_collection_literals

import 'package:get/get.dart';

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
  String? usdAmount;
  String? trxHash;
  String? type;
  String? status;
  RxBool isLoading = false.obs;
  String? requestedDate;
  String? requestedTime;
  String? approvedDate;
  String? approvedTime;

  History(
      {this.id,
        this.userId,
        this.usdAmount,
        this.trxHash,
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
    trxHash = json['trx_hash'];
    type = json['type'];
    status = json['status'];
    requestedDate = json['requested_date'];
    requestedTime = json['requested_time'];
    approvedDate = json['approved_date'];
    approvedTime = json['approved_time'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data =  Map<String, dynamic>();
    data['id'] = id;
    data['user_id'] = userId;
    data['usd_amount'] = usdAmount;
    data['trx_hash'] = trxHash;
    data['type'] = type;
    data['status'] = status;
    data['requested_date'] = requestedDate;
    data['requested_time'] = requestedTime;
    data['approved_date'] = approvedDate;
    data['approved_time'] = approvedTime;
    return data;
  }
}
