import 'package:step_app/networking/uitil_function.dart';

class WalletStatisticsModel {
  // String _stepBalance = '0.00';
  String _referralAmount = '';
  String _matchingAmount = '';
  String _stepReward = '';
  String _loyaltyEarning = '';
  String _totalWithdraw = '';
  //new
  String _totalBalance = '0.00';
  String _stepWalletBalance = '0.00';
  String _referralWalletBalance = '0.00';
  String _vestingWalletBalance = '0.00';
  String _stepCoinBalance = '0.00';
  String _businessCoinBalance = '0.00';
  String _termsCondition = '';
  WalletStatisticsModel();

  WalletStatisticsModel.fromMap(Map data) {
    // _stepBalance = apiPeramString(data['stepBalance']);
    _referralAmount = apiPeramString(data['referralAmount']);
    _matchingAmount = apiPeramString(data['matchingAmount']);
    _stepReward = apiPeramString(data['stepReward']);
    _loyaltyEarning = apiPeramString(data['loyalty_earning']);
    _totalWithdraw = apiPeramString(data['total_withdraw']);
    //new
    _totalBalance = apiPeramString(data['total_balance']);
    _stepWalletBalance = apiPeramString(data['step_wallet_balance']);
    _referralWalletBalance = apiPeramString(data['referral_wallet_balance']);
    _vestingWalletBalance = apiPeramString(data['vesting_wallet_balance']);
    _stepCoinBalance = apiPeramString(data['stepcoin_balance']);
    _businessCoinBalance = apiPeramString(data['businesscoin_balance']);
    _termsCondition = apiPeramString(data['termsCondition']);
  }

//  String get stepBalance => _stepBalance;
  String get referralAmount => _referralAmount;
  String get matchingAmount => _matchingAmount;
  String get stepReward => _stepReward;
  String get loyaltyEarning => _loyaltyEarning;
  String get totalWithdraw => _totalWithdraw;
  //new
  String get totalBalance => _totalBalance;
  String get stepWalletBalance => _stepWalletBalance;
  String get referralWalletBalance => _referralWalletBalance;
  String get vestingWalletBalance => _vestingWalletBalance;
  String get stepCoinBalance => _stepCoinBalance;
  String get businessCoinBalance => _businessCoinBalance;
  String get termsCondition => _termsCondition;
}
