import 'package:step_app/networking/uitil_function.dart';

// class NewVersionModel {
//   num _isActive = 0;
//   num _androidVersion = 0;
//   num _iosVersion = 0;

//   String _androidAppLink = '';
//   String _iosAppLink = '';
//   String _msg = '';

//   NewVersionModel();

//   NewVersionModel.fromMap(Map data, String msg) {
//     _isActive = apiPeramNumber(data['isActive']);
//     _androidVersion = apiPeramNumber(data['android_version']);
//     _iosVersion = apiPeramNumber(data['ios_version']);
//     _androidAppLink = apiPeramString(data['android_app_link']);
//     _iosAppLink = apiPeramString(data['ios_app_link']);
//     _msg = apiPeramString(msg);
//   }

//   bool get isActive => _isActive == 1 ? true : false;
//   num get androidVersion => _androidVersion;
//   num get iosVersion => _iosVersion;
//   String get androidAppLink => _androidAppLink;
//   String get iosAppLink => _iosAppLink;
//   String get msg => _msg;
// }
class NewVersionModel {
  bool _approval = false;
  String _appLink = '';
  String _msg = '';

  NewVersionModel();

  NewVersionModel.fromMap(Map data, String msg) {
    _approval = apiPeramBool(data['approval']);
    _appLink = apiPeramString(data['app_link']);
    _msg = apiPeramString(msg);
  }

  bool get approval => _approval;

  String get appLink => _appLink;
  String get msg => _msg;
}
