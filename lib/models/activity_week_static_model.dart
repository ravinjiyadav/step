// ignore_for_file: unreachable_switch_default

import 'package:step_app/networking/uitil_function.dart';
import 'package:step_app/utilities/enum.dart';

class ActivityWeekMonthStaticModel {
  num _totalGoal = 0;

  String _avgDailyDistance = '';
  String _avgSteps = '';
  String _totalDistance = '';
  String _caloriesBurn = '';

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
    _totalGoal = apiPeramNumber(statistics['total_goal']);

    _avgDailyDistance = apiPeramString(statistics['avg_daily_distance']);
    _avgSteps = apiPeramString(statistics['avg_steps']);
    _totalDistance = apiPeramString(statistics['total_distance']);
    _caloriesBurn = apiPeramString(statistics['calories_burn']);

    _totalSteps = apiPeramNumber(statistics['total_steps']);

    List weekData = getWeekData(activityTab, data);

    for (var i = 0; i < weekData.length; i++) {
      ActivityWeekMonthListModel activityWeekMonthListModel =
          ActivityWeekMonthListModel.fromMap(weekData[i], activityTab);
      _weekMonth.add(activityWeekMonthListModel);
      _flColumnChartValueList
          .add(double.parse(activityWeekMonthListModel.totalSteps.toString()));
    }
  }

  ActivityTab get enableTab => _enableTab;

  num get totalGoal => _totalGoal;

  List<ActivityWeekMonthListModel> get weekMonthList => _weekMonth;

  List<double> get flColumnChartValueList => _flColumnChartValueList;

  num get totalSteps => _totalSteps;

  String get stepsAverage => _avgSteps;

  String get distanceAverage => _avgDailyDistance;

  String get distanceTotal => _totalDistance;

  String get calorieBurn => _caloriesBurn;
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
