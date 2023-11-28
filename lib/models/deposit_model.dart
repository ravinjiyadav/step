import 'package:step_app/networking/uitil_function.dart';

class DepositHistoryModel {
  String _walletAddress = '';
  String _amount = '';
  String _txHash = '';
  String _timestamp = '';

  DepositHistoryModel();

  DepositHistoryModel.fromMap(Map data) {
    _walletAddress = apiPeramString(data['wallet_address']);
    _amount = apiPeramString(data['amount']);
    _txHash = apiPeramString(data['tx_hash']);
    _timestamp = apiPeramString(data['timestamp']);
  }

  String get walletAddress => _walletAddress;
  String get amount => _amount;
  String get txHash => _txHash;
  String get timestamp => _timestamp;
}
