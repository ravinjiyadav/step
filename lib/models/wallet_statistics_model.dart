import 'package:step_app/networking/uitil_function.dart';

class WalletStatisticsModel {
  String _referralAmount = '';
  String _matchingAmount = '';
  String _stepReward = '';
  String _loyaltyEarning = '';
  String _totalWithdraw = '';
  String _migrationRequest = '';
  String _migrationAmount = '';
  //new
  String _totalBalance = '0.00';
  String _totalBalanceAnanta = '0.00';
  String _totalBalanceMnt = '0.00';
  String _stepWalletBalance = '0.00';
  String _referralWalletBalance = '0.00';
  String _vestingWalletBalance = '0.00';
  String _stepCoinBalance = '0.00';
  String _nftCoinBalance = '0.00';
  String _businessCoinBalance = '0.00';
  String _termsCondition = '';
  String _creditBalance = '';
  String _creditNote = '';

  String _stepEarningAnant = '';
  String _matchingEarningAnant = '';
  String _referralEarningAnant = '';
  String _withdrawMnt = '';
  String _withdrawAnant = '';
  WalletStatisticsModel();

  WalletStatisticsModel.fromMap(Map data) {
    _referralAmount = apiPeramString(data['referralAmount']);
    _matchingAmount = apiPeramString(data['matchingAmount']);
    _stepReward = apiPeramString(data['stepReward']);
    _loyaltyEarning = apiPeramString(data['loyalty_earning']);
    _totalWithdraw = apiPeramString(data['total_withdraw']);
    _migrationRequest = apiPeramString(data['migration_request']);
    _migrationAmount = apiPeramString(data['migration_amount']);

    //new
    _totalBalance = apiPeramString(data['total_balance']);
    _totalBalanceAnanta = apiPeramString(data['total_balance_anannta']);
    _totalBalanceMnt = apiPeramString(data['total_balance_mnt']);
    _stepWalletBalance = apiPeramString(data['step_wallet_balance']);
    _referralWalletBalance = apiPeramString(data['referral_wallet_balance']);
    _vestingWalletBalance = apiPeramString(data['vesting_wallet_balance']);
    _stepCoinBalance = apiPeramString(data['stepcoin_balance']);
    _nftCoinBalance = apiPeramString(data['nftcoin_balance']);
    _businessCoinBalance = apiPeramString(data['businesscoin_balance']);
    _termsCondition = apiPeramString(data['termsCondition']);
    _creditBalance = apiPeramString(data['credit_balance']);
    _creditNote = apiPeramString(data['credit_note']);

    _stepEarningAnant = apiPeramString(data['step_earning_anant']);
    _matchingEarningAnant = apiPeramString(data['matching_earning_anant']);
    _referralEarningAnant = apiPeramString(data['referral_earning_anant']);
    _withdrawMnt = apiPeramString(data['withdraw_mnt']);
    _withdrawAnant = apiPeramString(data['withdraw_anant']);
  }

  String get referralAmount => _referralAmount;
  String get matchingAmount => _matchingAmount;
  String get stepReward => _stepReward;
  String get loyaltyEarning => _loyaltyEarning;
  String get totalWithdraw => _totalWithdraw;

  String get migrationRequest => _migrationRequest;
  String get migrationAmount => _migrationAmount;

  //new
  String get totalBalance => _totalBalance;
  String get totalBalanceAnanta => _totalBalanceAnanta;
  String get totalBalanceMnt => _totalBalanceMnt;
  String get stepWalletBalance => _stepWalletBalance;
  String get referralWalletBalance => _referralWalletBalance;
  String get vestingWalletBalance => _vestingWalletBalance;
  String get stepCoinBalance => _stepCoinBalance;
  String get nftCoinBalance => _nftCoinBalance;
  String get businessCoinBalance => _businessCoinBalance;
  String get termsCondition => _termsCondition;
  String get creditBalance => _creditBalance;
  String get creditNote => _creditNote;

  String get stepEarningAnant => _stepEarningAnant;
  String get matchingEarningAnant => _matchingEarningAnant;
  String get referralEarningAnant => _referralEarningAnant;
  String get withdrawMnt => _withdrawMnt;
  String get withdrawAnant => _withdrawAnant;
}
