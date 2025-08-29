import 'package:get/get.dart';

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


}

class Data {
  int? migrtionId;
  int? detailId;
  String? releaseDate;
  String? balanceAmount;
  String? releaseAmount;
  String? claim;
  bool? isEnable;
  String? claimDate;
  RxBool isClaimLoading = false.obs;

  Data(
      {this.migrtionId,
      this.detailId,
        this.releaseDate,
        this.balanceAmount,
        this.releaseAmount,
        this.claim,
        this.isEnable,
        this.claimDate,
      });

  Data.fromJson(Map<String, dynamic> json) {
    migrtionId = json['migrtion_id'];
    detailId = json['detail_id'];
    releaseDate = json['release_date'];
    balanceAmount = json['balance_amount'];
    releaseAmount = json['release_amount'];
    claim = json['claim'];
    isEnable = json['is_enable'];
    claimDate = json['claim_date'];
  }

}
