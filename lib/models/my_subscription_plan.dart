// ignore_for_file: unused_field

import 'package:step_app/networking/uitil_function.dart';
import 'package:step_app/utilities/const_funtions.dart';

class MyplanSubscription {
  String _image = "";
  String _name = "";
  int _editionTypeId = 0;
  int _isminted = 0;
  int _packagePlanId = 0;
  String _uniqueId = '';
  String _trxHash = '';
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
    _isminted = apiPeramInt(data['isminted']);
    _trxHash = apiPeramString(data['trxHash']);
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
  int get isminted => _isminted;
  String get image => _image;
  String get name => _name;
  String get trxHash => _trxHash;
  String get priceUSD => _priceUSD;
  String get uniqueId => _uniqueId;
  String get priceMNT => _priceMNT;
  String get capacity => _capacity;
  String get rewardPercent => _rewardPercent;
  String get perMonthReward =>
      (getDoubleFromString(_rewardPercent) * 31).toStringAsFixed(2);
  String get expiryDate => _expiryDate;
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
