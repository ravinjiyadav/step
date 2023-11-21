import 'package:step_app/networking/uitil_function.dart';

import '../networking/dio_api.dart';

class UserModel {
  int _userId = -1;
  int _loginType = -1;
  String _firstName = '';
  String _lastName = '';
  String _dob = '';
  int _gender = -1;
  String _mobileNumber = '';
  String _email = '';

  String _userName = '';

  String _passportImage = '';
  String _profilePic = '';

  int _referralId = -1;
  String _referralCode = '';
  String _referBy = '';

  // SignupByEnum _signUpBy = SignupByEnum.none;
  String _fcmToken = '';
  String _jwtToken = '';
  String _walletAddress = '';

  bool _allreadyLogin = false;

  UserModel();

  UserModel.fromMap(Map data, bool allreadyLogin) {
    String jwtToken = data['jwt'] ?? '';
    data = data['user'] ?? {};

    // SignupByEnum signupGet = SignupByEnum.none;
    // switch (data['loginType'] ?? 0) {
    //   case 0:
    //     signupGet = SignupByEnum.normal;
    //     break;

    //   case 1:
    //     signupGet = SignupByEnum.gmail;
    //     break;

    //   default:
    //     signupGet = SignupByEnum.none;
    //     break;
    // }

    _userId = apiPeramInt(data['id']);
    _loginType = apiPeramInt(data['loginType']);
    _firstName = apiPeramString(data['firstName']);
    _lastName = apiPeramString(data['lastName']);
    _dob = apiPeramString(data['dob']);
    _gender = apiPeramInt(data['gender']);
    _mobileNumber = apiPeramString(data['mobileNumber']);
    _email = apiPeramString(data['email']);
    _userName = apiPeramString(data['userName']);
    _passportImage = apiPeramString(data['passport']);
    _profilePic = apiPeramString(data['profilePic']);

    _referralCode = apiPeramString(data['referralCode']);
    _referralId = apiPeramInt(data['referralId']);
    _referBy = apiPeramString(data['referBy']);

    // _signUpBy = signupGet;

    _fcmToken = apiPeramString(data['FCM_token']);

    _jwtToken = jwtToken;
    _walletAddress = apiPeramString(data['walletAddress']);
    _allreadyLogin = allreadyLogin;
  }

  int get userId => _userId;
  int get loginType => _loginType;
  String get firstName => _firstName;
  String get dob => _dob;
  String get lastName => _lastName;
  String get name => '$_firstName $_lastName';
  String get mobileNumber => _mobileNumber;
  String get email => _email;

  String get referralCode => _referralCode;
  int get referralId => _referralId;
  String get referBy => _referBy;

  int get gender => _gender;
  String get userName => _userName;
  String get pasportImageUrl => DioAPI.imageBaseURL + _passportImage;
  String get profilePic => _profilePic;
  String get profilePicImageUrl => DioAPI.imageBaseURL + _profilePic;

  // SignupByEnum get signUpBy => _signUpBy;
  String get fcmToken => _fcmToken;
  String get jwtToken => _jwtToken;
  String get walletAddress => _walletAddress;
  bool get allreadyLogin => _allreadyLogin;
}
