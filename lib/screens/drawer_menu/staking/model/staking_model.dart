// ignore_for_file: prefer_collection_literals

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
        stakingPlans!.add(StakingPlans.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['vesting_balance'] = vestingBalance;
    data['terms'] = terms;
    if (stakingPlans != null) {
      data['staking_plans'] =
          stakingPlans!.map((v) => v.toJson()).toList();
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
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['id'] = id;
    data['duration_month'] = durationMonth;
    data['apy'] = apy;
    data['status'] = status;
    return data;
  }
}
