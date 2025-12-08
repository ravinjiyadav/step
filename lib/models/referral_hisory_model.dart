import 'package:step_app/networking/uitil_function.dart';

class ReferralHistoryModel {
  int _userPlanId = -1;
  String _amount = '';
  String _usdAmount = '';
  String _referralPercent = '';
  String _description = '';
  String _datetime = '';
  String _name = '';
  String _user = '';
  String _coinName = '';

  ReferralHistoryModel();

  ReferralHistoryModel.fromMap(Map data) {
    _userPlanId = apiPeramIntId(data['userPlanId']);
    _amount = apiPeramString(data['amount']);
    _usdAmount = apiPeramString(data['usdAmount']);
    _referralPercent = apiPeramString(data['referralPercent']);
    _description = apiPeramString(data['description']);
    _datetime = apiPeramString(data['datetime']);
    _name = apiPeramString(data['name']);
    _user = apiPeramString(data['user']);
    _coinName = apiPeramString(data['coinname']);
  }

  int get userPlanId => _userPlanId;
  String get amount => _amount;
  String get usdAmount => _usdAmount;
  String get referralPercent => _referralPercent;
  String get description => _description;
  String get datetime => _datetime;
  String get name => _name;
  String get user => _user;
  String get coinName => _coinName;
}

class ReferralUserModel {
  int _userId = -1;
  String _email = '';
  String _bnbAddress = '';
  String _joiningDate = '';
  String _packageCount = '';
  String _purchaseAmount = '';

  ReferralUserModel();

  ReferralUserModel.fromMap(Map data) {
    _userId = apiPeramIntId(data['userId']);
    _email = apiPeramString(data['email']);
    _bnbAddress = apiPeramString(data['bnb_address']);
    _joiningDate = apiPeramString(data['joiningDate']);
    _packageCount = apiPeramString(data['packageCount']);
    _purchaseAmount = apiPeramString(data['purchaseAmount']);
  }

  int get userId => _userId;
  String get email => _email;
  String get bnbAddress => _bnbAddress;
  String get joiningDate => _joiningDate;
  String get packageCount => _packageCount;
  String get purchaseAmount => _purchaseAmount;
}
