class StakingModel {
  bool? success;
  int? status;
  String? msg;
  int? epoch;
  Data? data;

  StakingModel({this.success, this.status, this.msg, this.epoch, this.data});

  StakingModel.fromJson(Map json) {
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
  String? vestingBalance;
  String? terms;
  List<StakingPlans>? stakingPlans;

  Data({this.vestingBalance, this.terms, this.stakingPlans});

  Data.fromJson(Map<String, dynamic> json) {
    vestingBalance = json['vesting_balance'];
    terms = json['terms'];
    if (json['staking_plans'] != null) {
      stakingPlans = <StakingPlans>[];
      json['staking_plans'].forEach((v) {
        stakingPlans!.add(new StakingPlans.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['vesting_balance'] = this.vestingBalance;
    data['terms'] = this.terms;
    if (this.stakingPlans != null) {
      data['staking_plans'] =
          this.stakingPlans!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class StakingPlans {
  int? id;
  int? durationMonth;
  int? apy;
  int? status;

  StakingPlans({this.id, this.durationMonth, this.apy, this.status});

  StakingPlans.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    durationMonth = json['duration_month'];
    apy = json['apy'];
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['duration_month'] = this.durationMonth;
    data['apy'] = this.apy;
    data['status'] = this.status;
    return data;
  }
}
