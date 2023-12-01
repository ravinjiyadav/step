import 'package:step_app/networking/uitil_function.dart';

class ActivityWeekMonthStaticModel {
  String _dayWithMaxSteps = '';
  num _maxSteps = 0;
  num _inMinutes = 0;
  num _totalGoal = 0;
  List<ActivityWeekMonthListModel> _weekMonth = <ActivityWeekMonthListModel>[];
  List<double> _flColumnChartValueList = [];

  ActivityWeekMonthStaticModel();

  ActivityWeekMonthStaticModel.fromMap(Map data) {
    _dayWithMaxSteps = apiPeramString(data['dayWithMaxSteps']);
    _maxSteps = apiPeramNumber(data['maxSteps']);
    _inMinutes = apiPeramNumber(data['in_minutes']);
    _totalGoal = apiPeramNumber(data['total_goal']);

    List weekData = data["week"] ?? [];
    for (var i = 0; i < weekData.length; i++) {
      ActivityWeekMonthListModel activityWeekMonthListModel =
          ActivityWeekMonthListModel.fromMap(weekData[i]);
      _weekMonth.add(activityWeekMonthListModel);
      _flColumnChartValueList
          .add(double.parse(activityWeekMonthListModel.totalSteps.toString()));
    }
  }

  String get dayWithMaxSteps => _dayWithMaxSteps;
  num get maxSteps => _maxSteps;
  num get inMinutes => _inMinutes;
  num get totalGoal => _totalGoal;
  List<ActivityWeekMonthListModel> get weekMonthList => _weekMonth;
  List<double> get flColumnChartValueList => _flColumnChartValueList;
}

class ActivityWeekMonthListModel {
  String _dayMonth = '';
  num _totalSteps = 0;
  num _totalDuration = 0;

  ActivityWeekMonthListModel();

  ActivityWeekMonthListModel.fromMap(Map data) {
    _dayMonth = apiPeramString(data['day']);
    _totalSteps = apiPeramNumber(data['total_steps']);
    _totalDuration = apiPeramNumber(data['total_duration']);
  }

  String get dayMonth => _dayMonth;
  num get totalSteps => _totalSteps;
  num get totalDuration => _totalDuration;
}
