class NftBoxDetailModel {
  bool? success;
  int? status;
  String? msg;
  int? epoch;
  NftDetailsData? data;

  NftBoxDetailModel(
      {this.success, this.status, this.msg, this.epoch, this.data});

  NftBoxDetailModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    status = json['status'];
    msg = json['msg'];
    epoch = json['epoch'];
    data =
        json['data'] != null ? new NftDetailsData.fromJson(json['data']) : null;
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

class NftDetailsData {
  String? amountUsd;
  String? amountMnt;
  BoxPurchaseDetails? boxPurchaseDetails;
  List<RewardCategories>? rewardCategories;

  NftDetailsData(
      {this.amountUsd,
      this.amountMnt,
      this.boxPurchaseDetails,
      this.rewardCategories});

  NftDetailsData.fromJson(Map<String, dynamic> json) {
    amountUsd = json['amount_usd'];
    amountMnt = json['amount_mnt'];

    boxPurchaseDetails = json['box_purchase_details'] != null
        ? new BoxPurchaseDetails.fromJson(json['box_purchase_details'])
        : null;
    if (json['reward_categories'] != null) {
      rewardCategories = <RewardCategories>[];
      json['reward_categories'].forEach((v) {
        rewardCategories!.add(new RewardCategories.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['amount_usd'] = this.amountUsd;
    data['amount_mnt'] = this.amountMnt;
    if (this.boxPurchaseDetails != null) {
      data['box_purchase_details'] = this.boxPurchaseDetails!.toJson();
    }
    if (this.rewardCategories != null) {
      data['reward_categories'] =
          this.rewardCategories!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class BoxPurchaseDetails {
  String? categoryName;
  String? rewardPercent;
  String? validity;
  String? expiryDate;

  BoxPurchaseDetails(
      {this.categoryName, this.rewardPercent, this.validity, this.expiryDate});

  BoxPurchaseDetails.fromJson(Map<String, dynamic> json) {
    categoryName = json['category_name'];
    rewardPercent = json['reward_percent'];
    validity = json['validity'];
    expiryDate = json['expiry_date'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['category_name'] = this.categoryName;
    data['reward_percent'] = this.rewardPercent;
    data['validity'] = this.validity;
    data['expiry_date'] = this.expiryDate;
    return data;
  }
}

class RewardCategories {
  String? categoryName;
  String? investmentRange;
  num? minAmount;
  String? roi;
  bool? active;
  bool? currentCategory;
  List<Booster>? booster;
  int? serialNo;

  RewardCategories(
      {this.categoryName,
      this.investmentRange,
      this.minAmount,
      this.roi,
      this.active,
      this.currentCategory,
      this.booster,
      this.serialNo});

  RewardCategories.fromJson(Map<String, dynamic> json) {
    categoryName = json['category_name'];
    investmentRange = json['investmentRange'];
    minAmount = json['min_amount'];
    roi = json['roi'];
    active = json['active'];
    currentCategory = json['current_category'];
    if (json['booster'] != null) {
      booster = <Booster>[];
      json['booster'].forEach((v) {
        booster!.add(new Booster.fromJson(v));
      });
    }
    serialNo = json['serial_no'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['category_name'] = this.categoryName;
    data['investmentRange'] = this.investmentRange;
    data['min_amount'] = this.minAmount;
    data['roi'] = this.roi;
    data['active'] = this.active;
    data['current_category'] = this.currentCategory;
    if (this.booster != null) {
      data['booster'] = this.booster!.map((v) => v.toJson()).toList();
    }
    data['serial_no'] = this.serialNo;
    return data;
  }
}

class Booster {
  int? referral;
  String? boosterRoi;

  Booster({this.referral, this.boosterRoi});

  Booster.fromJson(Map<String, dynamic> json) {
    referral = json['referral'];
    boosterRoi = json['booster_roi'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['referral'] = this.referral;
    data['booster_roi'] = this.boosterRoi;
    return data;
  }
}
