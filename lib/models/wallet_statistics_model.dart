import 'package:step_app/networking/uitil_function.dart';

class WalletStatisticsModel {
  String _stepBalance = '0.00';
  String _mainBalance = '';
  String _referralAmount = '';
  String _matchingAmount = '';
  String _stepReward = '';

  WalletStatisticsModel();

  WalletStatisticsModel.fromMap(Map data) {
    _stepBalance = apiPeramString(data['stepBalance']);
    _mainBalance = apiPeramString(data['mainBalance']);
    _referralAmount = apiPeramString(data['referralAmount']);
    _matchingAmount = apiPeramString(data['matchingAmount']);
    _stepReward = apiPeramString(data['stepReward']);
  }

  String get stepBalance => _stepBalance;
  String get mainBalance => _mainBalance;
  String get referralAmount => _referralAmount;
  String get matchingAmount => _matchingAmount;
  String get stepReward => _stepReward;
}
