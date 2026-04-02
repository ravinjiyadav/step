// ignore_for_file: prefer_collection_literals

import 'package:get/get_rx/src/rx_types/rx_types.dart';

class StakingHistoryModel {
  bool? success;
  int? status;
  String? msg;
  int? epoch;
  Data? data;

  StakingHistoryModel(
      {this.success, this.status, this.msg, this.epoch, this.data});

  StakingHistoryModel.fromJson(Map<String, dynamic> json) {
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
  int? userId;
  List<History>? history;

  Data({this.currentPage, this.userId, this.history});

  Data.fromJson(Map<String, dynamic> json) {
    currentPage = json['currentPage'];
    userId = json['user_id'];
    if (json['history'] != null) {
      history = <History>[];
      json['history'].forEach((v) {
        history!.add(History.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['currentPage'] = currentPage;
    data['user_id'] = userId;
    if (history != null) {
      data['history'] = history!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class History {
  int? id;
  int? stakeAmount;
  int? durationMonth;
  int? apy;
  String? date;
  String? releaseDate;
  int? claim;
  bool? isEnable;
  String? releaseAmount;
  String? stakeAmountCoinName;
  String? releaseAmountCoinName;
  RxBool isClaimLoading = false.obs;

  History(
      {
        this.stakeAmount,
        this.id,
      this.durationMonth,
      this.apy,
      this.date,
      this.releaseDate,
      this.claim,
      this.isEnable,
      this.releaseAmount,
      this.stakeAmountCoinName,
      this.releaseAmountCoinName
      });

  History.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    stakeAmount = json['stake_amount'];
    durationMonth = json['duration_month'];
    apy = json['apy'];
    date = json['date'];
    releaseDate = json['release_date'];
    claim = json['claim'];
    isEnable = json['is_enable'];
    releaseAmount = json['release_amount'];
    stakeAmountCoinName = json['stake_amount_coinname'];
    releaseAmountCoinName = json['release_amount_coinname'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['id'] = id;
    data['stake_amount'] = stakeAmount;
    data['duration_month'] = durationMonth;
    data['apy'] = apy;
    data['date'] = date;
    data['release_date'] = releaseDate;
    data['claim'] = claim;
    data['is_enable'] = isEnable;
    data['release_amount'] = releaseAmount;
    data['stake_amount_coinname'] = stakeAmountCoinName;
    data['release_amount_coinname'] = releaseAmountCoinName;
    return data;
  }
}
