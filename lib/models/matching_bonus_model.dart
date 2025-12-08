// Team List

import 'package:step_app/networking/uitil_function.dart';

class MatchingBonusTeamModel {
  int _id = -1;
  String _email = '';
  String _createdAt = '';
  String _referredBy = '';
  String _userPurchase = '';

  MatchingBonusTeamModel();

  MatchingBonusTeamModel.fromMap(Map data) {
    _id = apiPeramIntId(data['id']);
    _email = apiPeramString(data['email']);
    _createdAt = apiPeramString(data['created_at']);
    _referredBy = apiPeramString(data['referred_by']);
    _userPurchase = apiPeramString(data['user_purchase']);
  }

  int get id => _id;
  String get email => _email;
  String get createdAt => _createdAt;
  String get referredBy => _referredBy;
  String get userPurchase => _userPurchase;
}

// node list

class MatchingBonusNodeModel {
  int _id = -1;
  String _email = '';
  String _createdAt = '';
  String _bnbAddress = '';

  num _totalBusiness = 0;
  num _captureBalance = 0;
  num _remainingBalance = 0;

  MatchingBonusNodeModel();

  MatchingBonusNodeModel.fromMap(Map data) {
    _id = apiPeramIntId(data['id']);
    _email = apiPeramString(data['email']);
    _createdAt = apiPeramString(data['created_at']);
    _bnbAddress = apiPeramString(data['bnb_address']);

    _totalBusiness = apiPeramNumber(data['totalBusiness']);
    _captureBalance = apiPeramNumber(data['captureBalance']);
    _remainingBalance = apiPeramNumber(data['remainingBalance']);
  }

  int get id => _id;
  String get email => _email;
  String get createdAt => _createdAt;

  String get bnbAddress => _bnbAddress;

  num get totalBusiness => _totalBusiness;
  num get captureBalance => _captureBalance;
  num get remainingBalance => _remainingBalance;
}

// bonus history

class MatchingBonusHistoryModel {
  int _userPlanId = 0;
  String _amount = '';
  String _usdAmount = '';
  String _referralPercent = '';
  String _description = '';
  int? _packageplanid;
  String? _uniqueid;
  String _datetime = '';
  String _name = '';
  String _user = '';
  int _bonusType = 0;
  String _bonusName = '';
  String _coinName = '';

  MatchingBonusHistoryModel();

  MatchingBonusHistoryModel.fromMap(Map data) {
    _userPlanId = apiPeramInt(data['userPlanId']);
    _amount = apiPeramString(data['amount']);
    _usdAmount = apiPeramString(data['usdAmount']);
    _referralPercent = apiPeramString(data['referralPercent']);
    _description = apiPeramString(data['description']);
    _packageplanid = apiPeramInt(data['packageplanid']);
    _uniqueid = apiPeramString(data['uniqueid']);
    _datetime = apiPeramString(data['datetime']);
    _name = apiPeramString(data['name']);
    _user = apiPeramString(data['user']);
    _bonusName = apiPeramString(data['bonusname']);
    _bonusType = apiPeramInt(data['bonustype']);
    _coinName = apiPeramString(data['coinname']);

  }

  int get userPlanId => _userPlanId;
  String get amount => apiPeramDouble(_amount).toStringAsFixed(2);
  String get usdAmount => apiPeramDouble(_usdAmount).toStringAsFixed(2);
  String get referralPercent => _referralPercent;
  String get description => _description;
  int? get packageplanid => _packageplanid;
  String? get uniqueid => _uniqueid;
  String get datetime => _datetime;
  String get name => _name;
  String get user => _user;
  String get bonusName => _bonusName;
  int get bonusType => _bonusType;
  String get coinName => _coinName;
}

// nn
