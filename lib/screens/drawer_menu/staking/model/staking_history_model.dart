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
  int? stakeAmount;
  int? durationMonth;
  int? apy;
  String? date;
  String? releaseDate;
  int? claim;
  String? releaseAmount;

  History(
      {this.stakeAmount,
      this.durationMonth,
      this.apy,
      this.date,
      this.releaseDate,
      this.claim,
      this.releaseAmount});

  History.fromJson(Map<String, dynamic> json) {
    stakeAmount = json['stake_amount'];
    durationMonth = json['duration_month'];
    apy = json['apy'];
    date = json['date'];
    releaseDate = json['release_date'];
    claim = json['claim'];
    releaseAmount = json['release_amount'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['stake_amount'] = this.stakeAmount;
    data['duration_month'] = this.durationMonth;
    data['apy'] = this.apy;
    data['date'] = this.date;
    data['release_date'] = this.releaseDate;
    data['claim'] = this.claim;
    data['release_amount'] = this.releaseAmount;
    return data;
  }
}
