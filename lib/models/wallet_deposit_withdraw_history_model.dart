import 'package:step_app/networking/uitil_function.dart';

class WalletHistoryDepoWithModel {
  int _id = -1;
  String _txnType = '';
  int _userId = -1;
  String _usdAmount = '';
  String _time = '';
  String _requestDate = '';
  String _status = '';
  String _approvedDate = '';
  String _withdrawType = '';
  String _withdrawName = '';
  String _requestTime = '';
  String _approvedTime = '';

  WalletHistoryDepoWithModel();

  WalletHistoryDepoWithModel.fromMap(Map data) {
    _id = apiPeramIntId(data['id']);
    _txnType = apiPeramString(data['txnType']);
    _userId = apiPeramIntId(data['user_id']);

    _usdAmount = apiPeramString(data['usd_amount']);
    _time = apiPeramString(data['time']);
    _requestDate = apiPeramString(data['requestDate']);
    _status = apiPeramString(data['status']);
    _approvedDate = apiPeramString(data['approvedDate']);
    _withdrawType = apiPeramString(data['withdraw_type']);
    _withdrawName = apiPeramString(data['withdraw_name']);
    _requestTime = apiPeramString(data['requesttime']);
    _approvedTime = apiPeramString(data['approvedtime']);
  }

  int get id => _id;

  String get txnType => _txnType;

  int get userId => _userId;

  String get usdAmount => _usdAmount;

  String get time => _time;

  String get requestDate => _requestDate;

  String get status => _status;

  String get approvedDate => _approvedDate;

  String get withdrawType => _withdrawType;

  String get withdrawName => _withdrawName;

  String get requestTime => _requestTime;

  String get approvedTime => _approvedTime;
}
