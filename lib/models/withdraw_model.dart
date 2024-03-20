import 'package:step_app/networking/uitil_function.dart';
import 'package:step_app/utilities/const_funtions.dart';

class WithdrawStaticsModel {
  int _isActive = -1;
  String _miningRewardMinMntWithdraw = '';
  int _mntWithdrawPermitted = -1;
  String _mainBalance = '';
  String _stepBalance = '';
  String _mntWithdrawalFeePercent = '';

  WithdrawStaticsModel();

  WithdrawStaticsModel.fromMap(Map data) {
    _isActive = apiPeramInt(data["is_active"]);
    _miningRewardMinMntWithdraw =
        apiPeramString(data['mining_reward_min__mnt_withdraw']);
    _mntWithdrawPermitted = apiPeramInt(data["mnt_withdraw_permitted"]);
    _mainBalance = apiPeramString(data['main_balance']);
    _stepBalance = apiPeramString(data['step_balance']);
    _mntWithdrawalFeePercent =
        apiPeramString(data['mnt_withdrawal_fee_percent']);
  }
  int get isActive => _isActive;

  String get miningRewardMinMntWithdraw => _miningRewardMinMntWithdraw;
  int get mntWithdrawPermitted => _mntWithdrawPermitted;
  String get mainBalance =>
      getDoubleFromString(_mainBalance).toStringAsFixed(2);
  String get stepBalance =>
      getDoubleFromString(_stepBalance).toStringAsFixed(2);

  String get mntWithdrawalFeePercent => _mntWithdrawalFeePercent;
}

class WithdrawHistoryModel {
  int _id = -1;
  int _userId = -1;
  String _usdAmount = '';
  String _time = '';
  String _requestDate = '';
  String _status = '';
  String _approvedDate = '';
  String _withdrawType = '';

  WithdrawHistoryModel();

  WithdrawHistoryModel.fromMap(Map data) {
    _id = apiPeramInt(data["id"]);
    _userId = apiPeramInt(data["user_id"]);
    _usdAmount = apiPeramString(data['usd_amount']);
    _time = dateTimeFormatedDMMHHMMAm(data['time']);
    _requestDate = apiPeramString(data['requestDate']);
    _status = apiPeramString(data['status']);
    _approvedDate = apiPeramString(data['approvedDate']);
    _withdrawType = apiPeramString(data['withdraw_type']);
  }
  int get id => _id;
  int get userId => _userId;
  String get usdAmount => _usdAmount;
  String get time => _time;
  String get requestDate => _requestDate;
  String get status => _status;
  String get approvedDate => _approvedDate;
  String get withdrawType => _withdrawType;
}
