class MigrationHistoryModel {
  bool? success;
  int? status;
  String? msg;
  int? epoch;
  List<Data>? data;

  MigrationHistoryModel(
      {this.success, this.status, this.msg, this.epoch, this.data});

  MigrationHistoryModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    status = json['status'];
    msg = json['msg'];
    epoch = json['epoch'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(new Data.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['success'] = this.success;
    data['status'] = this.status;
    data['msg'] = this.msg;
    data['epoch'] = this.epoch;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Data {
  int? migrtionId;
  String? releaseDate;
  String? balanceAmount;
  String? releaseAmount;
  String? claim;
  bool? isEnable;
  String? claimDate;

  Data(
      {this.migrtionId,
        this.releaseDate,
        this.balanceAmount,
        this.releaseAmount,
        this.claim,
        this.isEnable,
        this.claimDate});

  Data.fromJson(Map<String, dynamic> json) {
    migrtionId = json['migrtion_id'];
    releaseDate = json['release_date'];
    balanceAmount = json['balance_amount'];
    releaseAmount = json['release_amount'];
    claim = json['claim'];
    isEnable = json['is_enable'];
    claimDate = json['claim_date'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['migrtion_id'] = this.migrtionId;
    data['release_date'] = this.releaseDate;
    data['balance_amount'] = this.balanceAmount;
    data['release_amount'] = this.releaseAmount;
    data['claim'] = this.claim;
    data['is_enable'] = this.isEnable;
    data['claim_date'] = this.claimDate;
    return data;
  }
}
