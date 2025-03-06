// ignore_for_file: unreachable_switch_default

import 'package:step_app/networking/uitil_function.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/enum.dart';

class ActivityWeekMonthStaticModel {
  String _dayWithMaxSteps = '';
  num _maxSteps = 0;
  int _inMinutes = 0;
  num _totalGoal = 0;
  final List<ActivityWeekMonthListModel> _weekMonth =
      <ActivityWeekMonthListModel>[];
  final List<double> _flColumnChartValueList = [];

  // total steps
  num _totalSteps = 0;
  ActivityTab _enableTab = ActivityTab.week;

  ActivityWeekMonthStaticModel();

  ActivityWeekMonthStaticModel.fromMap(Map data, ActivityTab activityTab) {
    _enableTab = activityTab;
    Map statistics = data["Statistics"] ?? {};
    _dayWithMaxSteps = apiPeramString(statistics['dayWithMaxSteps']);
    _maxSteps = apiPeramNumber(statistics['maxSteps']);
    _inMinutes = apiPeramInt(statistics['in_minutes']);
    _totalGoal = apiPeramNumber(statistics['total_goal']);

    List weekData = getWeekData(activityTab, data);

    for (var i = 0; i < weekData.length; i++) {
      ActivityWeekMonthListModel activityWeekMonthListModel =
          ActivityWeekMonthListModel.fromMap(weekData[i], activityTab);
      _weekMonth.add(activityWeekMonthListModel);
      _flColumnChartValueList
          .add(double.parse(activityWeekMonthListModel.totalSteps.toString()));

      _totalSteps = _totalSteps + activityWeekMonthListModel.totalSteps;
    }
  }

  ActivityTab get enableTab => _enableTab;
  String get dayWithMaxSteps => _dayWithMaxSteps;

  num get maxSteps => _maxSteps;
  int get inMinutes => _inMinutes;
  num get totalGoal => _totalGoal;
  List<ActivityWeekMonthListModel> get weekMonthList => _weekMonth;
  List<double> get flColumnChartValueList => _flColumnChartValueList;

  num get totalSteps => _totalSteps;
  String get stepsAvrage =>
      (_totalSteps / stepsAvrageWeekMonthPerm(enableTab)).toStringAsFixed(0);
  String get distanceAvrage =>
      ((_totalSteps / (stepsAvrageWeekMonthPerm(enableTab) * 1000)) * 0.75)
          .toStringAsFixed(2);
  String get distanceTotal => ((_totalSteps / 1000) * 0.75).toStringAsFixed(2);
 // String get hourFromMin => hourMinReadFormate(inMinutes);
  String get hourFromMin => convertMinutesToHoursAndMinutes(inMinutes);

  String get calloryBurn =>
      "${(totalSteps * 0.03).toStringAsFixed(2)} to ${(totalSteps * 0.04).toStringAsFixed(2)}";
}

class ActivityWeekMonthListModel {
  String _dayMonth = '';
  num _totalSteps = 0;
  num _totalDuration = 0;

  ActivityWeekMonthListModel();

  ActivityWeekMonthListModel.fromMap(Map data, ActivityTab activityTab) {
    _dayMonth = getDayMonth(activityTab, data);
    _totalSteps = apiPeramNumber(data['total_steps']);
    _totalDuration = apiPeramNumber(data['total_duration']);
  }

  String get dayMonth => _dayMonth;
  num get totalSteps => _totalSteps;
  num get totalDuration => _totalDuration;
}

List getWeekData(ActivityTab activityTab, Map data) {
  switch (activityTab) {
    case ActivityTab.everyday:
      return [];
    case ActivityTab.week:
      return data["week"] ?? [];
    case ActivityTab.month:
      return data["month"] ?? [];
    default:
      return [];
  }
}

String getDayMonth(ActivityTab activityTab, Map data) {
  switch (activityTab) {
    case ActivityTab.everyday:
      return "";
    case ActivityTab.week:
      return apiPeramString(data['day']);
    case ActivityTab.month:
      return apiPeramString(data['month']);
    default:
      return "";
  }
}

num stepsAvrageWeekMonthPerm(ActivityTab activityTab) {
  switch (activityTab) {
    case ActivityTab.everyday:
      return 1;
    case ActivityTab.week:
      return 7;
    case ActivityTab.month:
      return 12;
    default:
      return 7;
  }
}
