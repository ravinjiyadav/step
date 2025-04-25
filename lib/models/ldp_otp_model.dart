// import 'package:step_app/networking/uitil_function.dart';

// class LdpQualifierModel {
//   int _id = -1;
//   int _ldpId = -1;
//   num _isAttending = 0;
//   num _otp = 0;

//   String _mobile = '';
//   String _address = '';
//   num _isCheckout = 0;
//   num _qualifyCount = 0;
//   String _qrCode = '';
//   String _qrGenratedDate = '';

//   LdpQualifierModel();

//   LdpQualifierModel.fromMap(Map data) {
//     _id = apiPeramIntId(data['id']);
//     _ldpId = apiPeramIntId(data['ldpId']);
//     _isAttending = apiPeramNumber(data['isAttending']);
//     _otp = apiPeramNumber(data['otp']);
//     _mobile = apiPeramString(data['mobile']);
//     _address = apiPeramString(data['mobile']);
//     _isCheckout = apiPeramNumber(data['isCheckout']);
//     _qualifyCount = apiPeramNumber(data['qualifyCount']);
//     _qrCode = apiPeramString(data['qrCode']);
//     _qrGenratedDate = apiPeramString(data['qrGenratedDate']);
//   }

//   int get userId => _id;
//   int get ldpId => _ldpId;
//   num get isAttending => _isAttending;
//   num get otp => _otp;
//   String get mobile => _mobile;
//   String get address => _address;
//   num get isCheckout => _isCheckout;
//   num get qualifyCount => _qualifyCount;
//   String get qrCode => _qrCode;
//   String get qrGenratedDate => _qrGenratedDate;
//   // ----
//   bool get congratulationDialogAccess =>
//       ldpId != -1 && isAttending == 1 ? true : false;

//   bool get paymentEnableMeansSecondQualifire =>
//       ldpId != -1 && qualifyCount >= 1 ? true : false;

//   bool get qrCodeBtnEnable =>
//       ldpId != -1 && isCheckout == 0 && qrCode != "" ? true : false;
// }
