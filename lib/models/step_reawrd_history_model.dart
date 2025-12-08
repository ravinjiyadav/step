import 'package:step_app/networking/uitil_function.dart';

class StepRewardHistoryModel {
  String _uniqueId = '';
  String _amount = '';
  num _steps = 0;
  String _datetime = '';
  String _coinName = '';

  StepRewardHistoryModel();

  StepRewardHistoryModel.fromMap(Map data) {
    _uniqueId = apiPeramString(data['uniqueId']);
    _amount = apiPeramString(data['amount']);
    _steps = apiPeramNumber(data['steps']);
    _datetime = apiPeramString(data['datetime']);
    _coinName = apiPeramString(data['coinname']);
  }

  String get uniqueId => _uniqueId;
  String get amount => _amount;
  num get steps => _steps;
  String get datetime => _datetime;
  String get coinName => _coinName;
}
