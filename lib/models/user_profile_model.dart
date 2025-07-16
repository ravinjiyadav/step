import 'package:step_app/networking/uitil_function.dart';

class UserProfileModel {
  num _mainBalance = 0;
  int _userId = -1;

  String _bnbAddress = '';
  String _firstName = '';
  String _lastName = '';
  String _email = '';
  String _oldEmail = '';
  String _bio = '';
  String _referredBy = '';
  String _mobileNumber = '';
  String _profilePicName = '';
  String _userRank = '';
  num _block = 0;
  num _stage = 0;

  bool _isEmailVerify = false;
  bool _isPhoneVerify = false;
  String _countryName = '';
  String _countryCode = '';
  String _country = '';
  String _countryId = '';
  String _stateName = '';
  String _stateId = '';
  String _cityName = '';
  String _cityId = '';
  String _emoji = '';

  UserProfileModel();

  UserProfileModel.fromMap(Map data) {
    _mainBalance = apiPeramNumber(data['main_balance']);
    _userId = apiPeramIntId(data['id']);
    _bnbAddress = apiPeramString(data['bnb_address']);
    _firstName = apiPeramString(data['first_name']);
    _lastName = apiPeramString(data['last_name']);
    _email = apiPeramString(data['email']);
    _oldEmail = apiPeramString(data['old_email']);
    _bio = apiPeramString(data['bio']);
    _profilePicName = apiPeramString(data['profile_pic']);
    _block = apiPeramNumber(data['block']);
    _stage = apiPeramNumber(data['stage']);
    _stage = apiPeramNumber(data['stage']);
    _isEmailVerify = apiPeramBool(data['is_email_verify']);
    _isPhoneVerify = apiPeramBool(data['is_phone_verify']);
    _countryName = apiPeramString(data['country_name']);
    _referredBy = apiPeramString(data['referredBy']);
    _mobileNumber = apiPeramString(data['mobile']);
    _countryCode = apiPeramString(data['country_code']);
    _userRank = apiPeramString(data['user_rank']);
    _country = apiPeramString(data['country']);
    _countryId = apiPeramString(data['country_id']);
    _cityName = apiPeramString(data['city']);
    _stateName = apiPeramString(data['state']);
    _cityId = apiPeramString(data['city_id']);
    _stateId = apiPeramString(data['state_id']);
    _emoji = apiPeramString(data['emoji']);
  }

  num get mainBalance => _mainBalance;
  int get userId => _userId;
  String get bnbAddress => _bnbAddress;
  String get firstName => _firstName;
  String get lastName => _lastName;
  String get name => "$firstName $lastName";
  String get email => _email;
  String get oldEmail => _oldEmail;
  String get bio => _bio;
  String get profilePicName => _profilePicName;
  // bool get editEmailEnable => oldEmail == "" ? true : false;
  bool get isEmailVerify => _isEmailVerify;
  bool get isPhoneVerify => _isPhoneVerify;
  num get block => _block;
  num get stage => _stage;
  String get countryName => _countryName;
  String get referredBy => _referredBy;
  String get mobileNumber => _mobileNumber;
  String get countryCode => _countryCode;
  String get userRank => _userRank;
  String get country => _country;
  String get countryId => _countryId;
  String get stateId => _stateId;
  String get stateName => _stateName;
  String get cityId => _cityId;
  String get cityName => _cityName;
  String get emoji => _emoji;
}
