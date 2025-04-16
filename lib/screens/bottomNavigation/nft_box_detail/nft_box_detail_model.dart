// ignore_for_file: prefer_collection_literals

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
        json['data'] != null ? NftDetailsData.fromJson(json['data']) : null;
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
        ? BoxPurchaseDetails.fromJson(json['box_purchase_details'])
        : null;
    if (json['reward_categories'] != null) {
      rewardCategories = <RewardCategories>[];
      json['reward_categories'].forEach((v) {
        rewardCategories!.add(RewardCategories.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['amount_usd'] = amountUsd;
    data['amount_mnt'] = amountMnt;
    if (boxPurchaseDetails != null) {
      data['box_purchase_details'] = boxPurchaseDetails!.toJson();
    }
    if (rewardCategories != null) {
      data['reward_categories'] =
          rewardCategories!.map((v) => v.toJson()).toList();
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
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['category_name'] = categoryName;
    data['reward_percent'] = rewardPercent;
    data['validity'] = validity;
    data['expiry_date'] = expiryDate;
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
  String? imageUrl;
  List<Booster>? booster;

  RewardCategories(
      {this.categoryName,
      this.investmentRange,
      this.minAmount,
      this.roi,
      this.active,
      this.currentCategory,
      this.booster});

  RewardCategories.fromJson(Map<String, dynamic> json) {
    categoryName = json['category_name'];
    investmentRange = json['investment_range'];
    minAmount = json['min_amount'];
    roi = json['roi'];
    active = json['active'];
    currentCategory = json['current_category'];
    imageUrl = json['image_url'];
    if (json['booster'] != null) {
      booster = <Booster>[];
      json['booster'].forEach((v) {
        booster!.add(Booster.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['category_name'] = categoryName;
    data['investmentRange'] = investmentRange;
    data['min_amount'] = minAmount;
    data['roi'] = roi;
    data['active'] = active;
    data['current_category'] = currentCategory;
    data['image_url'] = imageUrl;
    if (booster != null) {
      data['booster'] = booster!.map((v) => v.toJson()).toList();
    }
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
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['referral'] = referral;
    data['booster_roi'] = boosterRoi;
    return data;
  }
}
