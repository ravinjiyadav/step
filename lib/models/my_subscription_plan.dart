// ignore_for_file: unused_field

import 'package:step_app/networking/uitil_function.dart';
import 'package:step_app/utilities/enum.dart';

class MyplanSubscription {
  int _id = 0;
  String _image = "";
  String _name = "";
  int _editionTypeId = -1;
  int _isminted = 0;
  int _isclaimed = 0;
  int _packagePlanId = -1;
  String _uniqueId = '';
  String _trxHash = '';
  String _priceUSD = "";
  String _priceMNT = '';
  String _capacity = '';
  String _rewardPercent = '';
  String _expiryDate = '';
  String _startDate = '';
  String _totalRewardEarnedOnNft = '';
  String _nftAddress = '';
  String _nftId = '';
  String _claimedTrxHash = '';
  bool _freeSignup = false;
  String _loyaltyBonusPercent = '';
  bool _nearExpiry = false;
  bool _isexpired = false;
  bool _isRenewed = false;
  bool _isAlpha = false;
  String _message = "";

  MyplanSubscription();
// {  claimedTrxHash: null}
  MyplanSubscription.fromMap(Map data) {
    _id = apiPeramInt(data['id']);
    _image = apiPeramString(data['image']);
    _name = apiPeramString(data['name']);
    _editionTypeId = apiPeramIntId(data['editionTypeId']);

    _packagePlanId = apiPeramIntId(data['packagePlanId']);
    _uniqueId = apiPeramString(data['uniqueId']);
    _priceUSD = apiPeramString(data['priceUSD']);
    _priceMNT = apiPeramString(data['priceMNT']);
    _capacity = apiPeramString(data['capacity']);
    _rewardPercent = apiPeramString(data['rewardPercent']);
    _expiryDate = apiPeramString(data['expiryDate']);
    _startDate = apiPeramString(data['startdate']);
    _isminted = apiPeramInt(data['isminted']);
    _isclaimed = apiPeramInt(data['isclaimed']);
    _trxHash = apiPeramString(data['trxHash']);
    _claimedTrxHash = apiPeramString(data['claimedTrxHash']);
    _freeSignup = apiPeramBool(data['free_signup']);
    _loyaltyBonusPercent = apiPeramString(data['loyalty_bonus_percent']);

    //
    _totalRewardEarnedOnNft = apiPeramString(data['totalRewardEarnedOnNft']);
    _nftAddress = apiPeramString(data['nftAddress']);
    _nftId = apiPeramString(data['nftId']);
    _nearExpiry = apiPeramBool(data['near_expiry']);
    _isexpired = apiPeramBool(data['isexpired']);
    _isRenewed = apiPeramBool(data['is_renewed']);
    _isAlpha = apiPeramBool(data['is_alpha']);
    _message = apiPeramString(data['message']);
  }

  int get editionTypeId => _editionTypeId;
  int get id => _id;
  int get packagePlanId => _packagePlanId;
  int get isminted => _isminted;
  int get isClaimed => _isclaimed;

  String get image => _image;
  String get name => _name;
  String get trxHash => _trxHash;
  String get priceUSD => _priceUSD;
  String get uniqueId => _uniqueId;
  String get priceMNT => _priceMNT;
  String get capacity => _capacity;
  String get rewardPercent => _rewardPercent;
  String get perMonthReward =>
      (apiPeramDouble(_rewardPercent) * 31).toStringAsFixed(2);
  String get expiryDate => _expiryDate;
  String get startDate => _startDate;
  String get totalRewardEarnedOnNft => _totalRewardEarnedOnNft;
  String get nftAddress => _nftAddress;
  String get nftId => _nftId;
  String get claimedTrxHash => _claimedTrxHash;
  bool get freeSignup => _freeSignup;
  String get loyaltyBonusPercent => _loyaltyBonusPercent;
  bool get nearExpiry => _nearExpiry;
  bool get isExpired => _isexpired;
  bool get isRenewed => _isRenewed;
  bool get isAlpha => _isAlpha;
  String get message => _message;

  // --------------------------------------
  MintClaimCondition get mintClaimCondition =>
      getMintClaimCondition(isminted, isClaimed);

  //------- mint btn 1  ------------------------
  ButtonType get viewMinTrx1BtnType => ButtonType.enableType;
  String get viewMinTrx1BtnName => getMintBtnName(mintClaimCondition);

  // ---------- claim btn 2 --------------------
  // ButtonType get claimBtn2BtnType =>
  // // mintClaimCondition == MintClaimCondition.mint0
  // // ? ButtonType.disableType
  // // : ButtonType.enableType;

  String get claimBtn2BtnName => getClaimBtnName(mintClaimCondition);

  // ------------------------------------------------
}

MintClaimCondition getMintClaimCondition(int isminted, int isClaimed) {
  if (isminted == 0) {
    return MintClaimCondition.mint0;
  } else if (isminted == 1 && isClaimed == 0) {
    return MintClaimCondition.mint1claim0;
  } else if (isminted == 1 && isClaimed == 1) {
    return MintClaimCondition.mint1claim1;
  } else {
    return MintClaimCondition.none;
  }
}

// mint btn

String getMintBtnName(MintClaimCondition mintClaimCondition) {
  if (mintClaimCondition == MintClaimCondition.mint0) {
    return "Mint";
  } else if (mintClaimCondition == MintClaimCondition.mint1claim0) {
    return "Blockchain View";
  } else if (mintClaimCondition == MintClaimCondition.mint1claim1) {
    return "Blockchain View";
  } else {
    return "";
  }
}

// claim btn

String getClaimBtnName(MintClaimCondition mintClaimCondition) {
  return "Claim";
  // if (mintClaimCondition == MintClaimCondition.mint0) {
  //   return "Claim";
  // } else if (mintClaimCondition == MintClaimCondition.mint1claim0) {
  //   return "Claim";
  // } else if (mintClaimCondition == MintClaimCondition.mint1claim1) {
  //   return "View Claim Trx";
  // } else {
  //   return "";
  // }
}

// class History {
//   int? userId;
//   int? packagePlanId;
//   String? priceUSD;
//   String? priceMNT;
//   String? datetime;
//   int? editionTypeId;
//   String? name;
//   String? image;

//   History(
//       {this.userId,
//       this.packagePlanId,
//       this.priceUSD,
//       this.priceMNT,
//       this.datetime,
//       this.editionTypeId,
//       this.name,
//       this.image});

//   History.fromJson(Map<String, dynamic> json) {
//     userId = json['userId'];
//     packagePlanId = json['packagePlanId'];
//     priceUSD = json['priceUSD'];
//     priceMNT = json['priceMNT'];
//     datetime = json['datetime'];
//     editionTypeId = json['editionTypeId'];
//     name = json['name'];
//     image = json['image'];
//   }

//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['userId'] = this.userId;
//     data['packagePlanId'] = this.packagePlanId;
//     data['priceUSD'] = this.priceUSD;
//     data['priceMNT'] = this.priceMNT;
//     data['datetime'] = this.datetime;
//     data['editionTypeId'] = this.editionTypeId;
//     data['name'] = this.name;
//     data['image'] = this.image;
//     return data;
//   }
// }
