// class SubscriptionModel {
//   bool? success;
//   int? status;
//   String? msg;
//   int? epoch;
//   Data? data;

//   SubscriptionModel(
//       {this.success, this.status, this.msg, this.epoch, this.data});

//   SubscriptionModel.fromJson(Map<String, dynamic> json) {
//     success = json['success'];
//     status = json['status'];
//     msg = json['msg'];
//     epoch = json['epoch'];
//     data = json['data'] != null ? new Data.fromJson(json['data']) : null;
//   }

//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['success'] = this.success;
//     data['status'] = this.status;
//     data['msg'] = this.msg;
//     data['epoch'] = this.epoch;
//     if (this.data != null) {
//       data['data'] = this.data!.toJson();
//     }
//     return data;
//   }
// }

// class Data {
//   List<Myplan>? myplan;
//   List<History>? history;

//   Data({this.myplan, this.history});

//   Data.fromJson(Map<String, dynamic> json) {
//     if (json['myplan'] != null) {
//       myplan = <Myplan>[];
//       json['myplan'].forEach((v) {
//         myplan!.add(new Myplan.fromJson(v));
//       });
//     }
//     if (json['history'] != null) {
//       history = <History>[];
//       json['history'].forEach((v) {
//         history!.add(new History.fromJson(v));
//       });
//     }
//   }

//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     if (this.myplan != null) {
//       data['myplan'] = this.myplan!.map((v) => v.toJson()).toList();
//     }
//     if (this.history != null) {
//       data['history'] = this.history!.map((v) => v.toJson()).toList();
//     }
//     return data;
//   }
// }

// ignore_for_file: unused_field

import 'package:step_app/networking/uitil_function.dart';
import 'package:step_app/utilities/const_funtions.dart';

class MyplanSubscription {
  String _image = "";
  String _name = "";
  int _editionTypeId = 0;
  int _packagePlanId = 0;
  String _uniqueId = '';
  String _priceUSD = "";
  String _priceMNT = '';
  String _capacity = '';
  String _rewardPercent = '';
  String _expiryDate = '';

  MyplanSubscription();

  MyplanSubscription.fromMap(Map data) {
    _image = apiPeramString(data['image']);
    _name = apiPeramString(data['name']);
    _editionTypeId = apiPeramInt(data['editionTypeId']);
    _packagePlanId = apiPeramInt(data['packagePlanId']);
    _uniqueId = apiPeramString(data['uniqueId']);
    _priceUSD = apiPeramString(data['priceUSD']);
    _priceMNT = apiPeramString(data['priceMNT']);
    _capacity = apiPeramString(data['capacity']);
    _rewardPercent = apiPeramString(data['rewardPercent']);
    _expiryDate = apiPeramString(data['expiryDate']);
  }

  int get editionTypeId => _editionTypeId;
  int get packagePlanId => _packagePlanId;
  String get image => _image;
  String get name => _name;
  String get priceUSD => _priceUSD;
  String get uniqueId => _uniqueId;
  String get priceMNT => _priceMNT;
  String get capacity => _capacity;
  String get rewardPercent => _rewardPercent;
  String get perMonthReward =>
      (getDoubleFromString(_rewardPercent) * 31).toStringAsFixed(2);
  String get expiryDate => _expiryDate;
}

//   int get id => _id;
//   String get email => _email;
//   String get createdAt => _createdAt;

//   String get bnbAddress => _bnbAddress;

//   num get totalBusiness => _totalBusiness;
//   num get captureBalance => _captureBalance;
//   num get remainingBalance => _remainingBalance;
// }

// // bonus history

// class MatchingBonusHistoryModel {
//   int _userPlanId = 0;
//   String _amount = '';
//   String _usdAmount = '';
//   String _referralPercent = '';
//   String _description = '';
//   String _datetime = '';
//   String _name = '';
//   String _user = '';

//   MatchingBonusHistoryModel();

//   MatchingBonusHistoryModel.fromMap(Map data) {
//     _userPlanId = apiPeramInt(data['userPlanId']);
//     _amount = apiPeramString(data['amount']);
//     _usdAmount = apiPeramString(data['usdAmount']);
//     _referralPercent = apiPeramString(data['referralPercent']);
//     _description = apiPeramString(data['description']);
//     _datetime = apiPeramString(data['datetime']);
//     _name = apiPeramString(data['name']);
//     _user = apiPeramString(data['user']);
//   }

//   int get userPlanId => _userPlanId;
//   String get amount => _amount;
//   String get usdAmount => _usdAmount;
//   String get referralPercent => _referralPercent;
//   String get description => _description;
//   String get datetime => _datetime;
//   String get name => _name;
//   String get user => _user;

class History {
  int? userId;
  int? packagePlanId;
  String? priceUSD;
  String? priceMNT;
  String? datetime;
  int? editionTypeId;
  String? name;
  String? image;

  History(
      {this.userId,
      this.packagePlanId,
      this.priceUSD,
      this.priceMNT,
      this.datetime,
      this.editionTypeId,
      this.name,
      this.image});

  History.fromJson(Map<String, dynamic> json) {
    userId = json['userId'];
    packagePlanId = json['packagePlanId'];
    priceUSD = json['priceUSD'];
    priceMNT = json['priceMNT'];
    datetime = json['datetime'];
    editionTypeId = json['editionTypeId'];
    name = json['name'];
    image = json['image'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['userId'] = this.userId;
    data['packagePlanId'] = this.packagePlanId;
    data['priceUSD'] = this.priceUSD;
    data['priceMNT'] = this.priceMNT;
    data['datetime'] = this.datetime;
    data['editionTypeId'] = this.editionTypeId;
    data['name'] = this.name;
    data['image'] = this.image;
    return data;
  }
}
