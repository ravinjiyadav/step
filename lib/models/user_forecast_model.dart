import 'package:step_app/networking/uitil_function.dart';

class UserforeCastModel {
  String _stepsPerDay = '';
  String _minCaloriesPerDay = '';
  String _averageAppUsagePerDay = '';
  String _distancePerDay = '';
  String _calories = '';

  UserforeCastModel();
  UserforeCastModel.fromMap(Map data) {
    _stepsPerDay = apiPeramString(data['StepsPerDay']);
    _minCaloriesPerDay = apiPeramString(data['minCaloriesPerDay']);
    _averageAppUsagePerDay = apiPeramString(data['averageAppUsagePerDay']);
    _distancePerDay = apiPeramString(data['DistancePerDay']);
    _calories = apiPeramString(data['calories']);
  }

  String get stepsPerDay => _stepsPerDay;
  String get minCaloriesPerDay => _minCaloriesPerDay;
  String get averageAppUsagePerDay => _averageAppUsagePerDay;
  String get distancePerDay => _distancePerDay;
  String get calories => _calories;
}
