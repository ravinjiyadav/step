import 'package:step_app/networking/uitil_function.dart';

// class NewVersionModel {
//   bool _approval = false;
//   String _appLink = '';
//   String _msg = '';
//
//   NewVersionModel();
//
//   NewVersionModel.fromMap(Map data, String msg) {
//     _approval = apiPeramBool(data['approval']);
//     _appLink = apiPeramString(data['app_link']);
//     _msg = apiPeramString(msg);
//   }
//
//   bool get approval => _approval;
//
//   String get appLink => _appLink;
//   String get msg => _msg;
// }

class NewVersionModel {
  bool _approval = false;
  String _appLink = '';
  String _msg = '';
  bool _showMaintenancePopup = false;
  bool _isAppInMaintenance = false;
  String _maintenanceMsg = '';
  String _maintenanceTitle = '';

  NewVersionModel();

  NewVersionModel.fromMap(Map data, String msg) {
    _approval = apiPeramBool(data['approval']);
    _appLink = apiPeramString(data['app_link']);
    _msg = apiPeramString(msg);

    _showMaintenancePopup = apiPeramBool(data['showMaintenancePopup']);
    _isAppInMaintenance = apiPeramBool(data['isAppInMaintenance']);
    _maintenanceMsg = apiPeramString(data['maintenanceMsg']);
    _maintenanceTitle = apiPeramString(data['maintenanceTitle']);
     // _showMaintenancePopup = true;
     // _isAppInMaintenance = false;
     // _maintenanceMsg = "Currently Over app in maintenance you can not use it from date to toDate";
  }

  bool get approval => _approval;

  String get appLink => _appLink;
  String get msg => _msg;

  bool get showMaintenancePopup => _showMaintenancePopup;

  bool get isAppInMaintenance => _isAppInMaintenance;

  String get maintenanceMsg => _maintenanceMsg;
  String get maintenanceTitle => _maintenanceTitle;
}


