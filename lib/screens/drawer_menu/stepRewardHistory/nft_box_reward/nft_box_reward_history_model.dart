class NftBoxRewardHistoryModel {
  bool? success;
  int? status;
  String? msg;
  int? epoch;
  List<NftReward>? data;

  NftBoxRewardHistoryModel(
      {this.success, this.status, this.msg, this.epoch, this.data});

  NftBoxRewardHistoryModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    status = json['status'];
    msg = json['msg'];
    epoch = json['epoch'];
    if (json['data'] != null) {
      data = <NftReward>[];
      json['data'].forEach((v) {
        data!.add(new NftReward.fromJson(v));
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

class NftReward {
  String? reward;
  String? steps;
  String? rewardPercent;
  String? rewardDate;
  String? mntPrice;

  NftReward(
      {this.reward,
        this.steps,
        this.rewardPercent,
        this.rewardDate,
        this.mntPrice});

  NftReward.fromJson(Map<String, dynamic> json) {
    reward = json['reward'];
    steps = json['steps'];
    rewardPercent = json['reward_percent'];
    rewardDate = json['reward_date'];
    mntPrice = json['mnt_price'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['reward'] = this.reward;
    data['steps'] = this.steps;
    data['reward_percent'] = this.rewardPercent;
    data['reward_date'] = this.rewardDate;
    data['mnt_price'] = this.mntPrice;
    return data;
  }
}
