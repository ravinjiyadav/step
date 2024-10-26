import 'package:step_app/networking/uitil_function.dart';

class UserModel {
  int _userId = -1;
  String _email = '';
  String _bnbAddress = '';
  String _referralCode = '';
  int _countryId = -1;
  String _jwtToken = "";
  bool _allreadyLogin = false;

  UserModel();

  UserModel.fromMap(Map data, bool allreadyLogin) {
    _userId = apiPeramIntId(data['id']);
    _email = apiPeramString(data['email']);
    _bnbAddress = apiPeramString(data['bnb_address']);
    _referralCode = apiPeramString(data['referral_code']);
    _countryId = apiPeramIntId(data['country']);

    _jwtToken = apiPeramString(data['authToken']);
    _allreadyLogin = allreadyLogin;
  }

  int get userId => _userId;
  String get email => _email;
  String get bnbAddress => _bnbAddress;
  String get referralCode => _referralCode;
  int get countryId => _countryId;
  String get jwtToken => _jwtToken;
  bool get allreadyLogin => _allreadyLogin;
}
