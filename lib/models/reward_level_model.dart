import 'package:step_app/networking/uitil_function.dart';

class RewardLevelModel {
  String _amount = '';
  String _level = '';
  String _percent = '';
  String _datetime = '';
  String _date = '';
  String _count = '';
  String _uniqueid = '';

  RewardLevelModel();

  RewardLevelModel.fromMap(Map data) {
    _amount = apiPeramString(data['amount']);
    _level = apiPeramString(data['level']);
    _percent = apiPeramString(data['percent']);
    _datetime = dateTimeFormatedDMMHHMMAm(data['date']);
    _date = apiPeramString(data['date']);
    _date = apiPeramString(data['date']);
    _count = apiPeramString(data['count']);
    _uniqueid = apiPeramString(data['uniqueId']);
  }

  String get amount => _amount;
  String get level => _level;
  String get percent => _percent;
  String get datetime => _datetime;
  String get date => _date;
  String get count => _count;
  String get uniqueid => _uniqueid;
}
