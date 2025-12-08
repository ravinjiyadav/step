class MigrationInfoModel {
  bool? success;
  int? status;
  String? msg;
  int? epoch;
  Data? data;

  MigrationInfoModel(
      {this.success, this.status, this.msg, this.epoch, this.data});

  MigrationInfoModel.fromJson(Map<String, dynamic> json) {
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
  String? stepBalance;
  String? referralBalance;
  String? terms;
  String? migrationReturnPercent;

  Data(
      {this.stepBalance,
        this.referralBalance,
        this.terms,
        this.migrationReturnPercent});

  Data.fromJson(Map<String, dynamic> json) {
    stepBalance = json['step_balance'];
    referralBalance = json['referral_balance'];
    terms = json['terms'];
    migrationReturnPercent = json['migrationReturnPercent'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['step_balance'] = this.stepBalance;
    data['referral_balance'] = this.referralBalance;
    data['terms'] = this.terms;
    data['migrationReturnPercent'] = this.migrationReturnPercent;
    return data;
  }
}
