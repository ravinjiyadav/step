// ignore_for_file: prefer_collection_literals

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
        data!.add(NftReward.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['success'] = success;
    data['status'] = status;
    data['msg'] = msg;
    data['epoch'] = epoch;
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
  String? coinName;

  NftReward(
      {this.reward,
        this.steps,
        this.rewardPercent,
        this.rewardDate,
        this.mntPrice,
        this.coinName,
        });

  NftReward.fromJson(Map<String, dynamic> json) {
    reward = json['reward'];
    steps = json['steps'];
    rewardPercent = json['reward_percent'];
    rewardDate = json['reward_date'];
    mntPrice = json['mnt_price'];
    coinName = json['coinname'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['reward'] = reward;
    data['steps'] = steps;
    data['reward_percent'] = rewardPercent;
    data['reward_date'] = rewardDate;
    data['mnt_price'] = mntPrice;
    data['coinname'] = coinName;
    return data;
  }
}
