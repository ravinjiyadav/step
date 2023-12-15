import 'package:flutter/cupertino.dart';
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_background_service/flutter_background_service.dart';
import 'package:pedometer/pedometer.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:step_app/helper/database_helper.dart';
import 'package:step_app/logger/app_logger.dart';
import 'package:step_app/networking/network_calls.dart';
import 'package:step_app/networking/uitil_function.dart';
import 'package:step_app/screens/bottomNavigation/dashboard/model/start_walk_model.dart';
import 'package:step_app/screens/bottomNavigation/dashboard/model/verify_user_time_model.dart';
import 'package:step_app/utilities/shared_preference.dart';
import 'package:step_app/widgets/snakbar_toast.dart';
import 'model/dashboard_data_model.dart';

class DashBoardScreenProvider extends ChangeNotifier {
  final dbHelper = DatabaseHelper();
  final int totalWalkMinuteForUserAdminSide = 360;

  late Stream<StepCount> _stepCountStream;
  late Stream<PedestrianStatus> _pedestrianStatusStream;
  String status = 'stopped';

  int totalSteps = 0;
  int oldCompleteSteps = 0;
  int startStep = 0;
  int endStep = 0;

  int newWalkStep = 0;

  bool isWalking = false;
  bool isGetInitialValue = false;

  Timer? apiTimerForSendWalkData;

  bool isLoading = true;

  DateTime? startTime;
  DateTime? stopTime;

  DashboardDataModel? dashboardDataModel;
  StartWalkModel? startWalkModel;

  /// walk timer related var
  Timer? walkTimer;
  int walkHours = 0;
  int walkMinutes = 0;
  int walkSeconds = 0;
  int totalMinutes = 0;
  bool startButtonShow = true;
  int walkId = 0;
  double valueForHorizontalProgress = 0.0;
  double valueForCircularProgress = 0.0;

  DashBoardScreenProvider() {
    AppLogger.logD("Provider init called");
  }

  dashboardApiCallOrNot() {
    if (isWalking == false) {
      dashboardGetDataApi();
    }
  }

  Future<void> dashboardGetDataApi() async {
    dashboardDataModel = DashboardDataModel();
    isLoading = true;
    AppLogger.logD("Dashboard Api is called");

    AppLogger.logD("Current Time millisecondsSinceEpoch");

    DateTime dateTime = DateTime.now();

    double time = dateTime.toUtc().millisecondsSinceEpoch / 1000;
    int epochTime = time.toInt();

    await NetworkCalls.dashboardDataApi(queryParameter: {
      "epoch": epochTime,
      "timezone": dateTime.timeZoneOffset.inMinutes
    }).then((value) {
      if (value.success == true) {
        dashboardDataModel = value;

        oldCompleteSteps =
            int.parse(dashboardDataModel?.data?.totalsteps ?? "0");
        totalSteps = int.parse(dashboardDataModel?.data?.totalsteps ?? "0");

        setWalkTime();

        checkEpochTime();

        newDashboardLogic();
      } else {
        showdialogApiError(value.msg ?? "");
      }
    }).onError((error, stackTrace) {
      isLoading = false;

      notifyListeners();
    });

    isLoading = false;

    notifyListeners();
  }

  newDashboardLogic() {
    if (dashboardDataModel?.data?.walkId != null &&
        dashboardDataModel?.data?.walkId != 0) {
      checkPermission();
      initPlatformState();
      startButtonShow = false;
      startTime = DateTime.parse(dashboardDataModel?.data?.startTime ?? "");

      walkId = dashboardDataModel?.data?.walkId ?? 0;

      int totalDurationFromApi =
          int.parse(dashboardDataModel?.data?.totalDuration ?? "0");

      if (totalDurationFromApi < 360) {
        //Then Automatic Walk start

        setDataAfterStartWalkSuccess();
      } else {
        walkHours = 6;
        //new code
        final service = FlutterBackgroundService();
        service.invoke("stopService");

        //sync data logic
        syncDataLogic();
      }
    } else {
      //new code
      final service = FlutterBackgroundService();
      service.invoke("stopService");
    }
  }

  syncDataLogic() {
    AppLogger.logD("syncDataLogic method call");
    AppLogger.logD("Start time ${Preference().getStartTime()}");
    if (Preference().getLastWalkSync() == false) {
      if (Preference().getStartTime() != "") {
        DateTime givenTime = DateTime.parse(Preference().getStartTime());
        DateTime now = DateTime.now();

        bool isToday = givenTime.year == now.year &&
            givenTime.month == now.month &&
            givenTime.day == now.day;

        if (isToday == true) {
          AppLogger.logD("syncDataLogic Api Call");
          syncWalkDataApi();
        }
      }
    }
  }

  syncWalkDataApi() async {
    int prefTotalStep = Preference().getTotalStep();

    int prefWalkId = Preference().getWalkId();
    AppLogger.logD("Walk id ${Preference().getWalkId()}");
    AppLogger.logD("Step id ${prefWalkId}");

    String binaryString1 = (prefTotalStep * 18).toRadixString(2);
    String binaryString2 = (prefTotalStep * 25).toRadixString(2);

    await NetworkCalls.syncStepApi({
      "id": prefWalkId,
      "step_count": [binaryString1, binaryString2],
    }).then((value) {
      if (value.success == true) {
        Preference.setLastWalkSync(true);
      } else {}
    }).onError((error, stackTrace) {
      AppLogger.logD("On Error onFailure call");
    });

    notifyListeners();
  }

  Future<void> startWalkApi({
    required ValueChanged<String> onSuccess,
    required ValueChanged<String> onFailure,
  }) async {
    startWalkModel = StartWalkModel();
    startTime = DateTime.now();
    newWalkStep = 0;

    await NetworkCalls.startWalkApi().then((value) {
      if (value.success == true) {
        startWalkModel = value;

        walkId = startWalkModel?.data?.walkId ?? 0;

        onSuccess.call("");

        setDataAfterStartWalkSuccess(); // Set data like start timer,isWalking = true etc.
      } else {
        onFailure.call("");
        showdialogApiError(value.msg ?? "");
      }
    }).onError((error, stackTrace) {
      notifyListeners();
    });

    notifyListeners();
  }

  stopWalkApi({
    required DateTime? stopTimeForApi,
    required String? from,
    ValueChanged<String>? onFailure,
  }) async {
    AppLogger.logD("Walk id $walkId");
    AppLogger.logD("New steps $newWalkStep");
    AppLogger.logD("Total steps $totalSteps");
    AppLogger.logD("startTime $startTime");
    AppLogger.logD("stopTime $stopTimeForApi");

    AppLogger.logD("Stop Api Call");

    // String binaryString1 = (newWalkStep * 18).toRadixString(2);
    // String binaryString2 = (newWalkStep * 25).toRadixString(2);

    String binaryString1 = (totalSteps * 18).toRadixString(2);
    String binaryString2 = (totalSteps * 25).toRadixString(2);

    await NetworkCalls.stopWalkApi({
      "id": walkId,
      "step_count": [binaryString1, binaryString2],
      "start": startTime.toString() ?? "",
      "stop": stopTimeForApi.toString() ?? ""
    }).then((value) {
      if (value.success == true) {
        Preference.setLastWalkSync(true);
      } else {
        insertStepDataIntoPref();
        onFailure?.call("");
        if (from == "StopButtonClick") {
          showdialogApiError(value.msg ?? "");

          ///Here sqlite use
        }
      }
    }).onError((error, stackTrace) {
      insertStepDataIntoPref();

      AppLogger.logD("On Error onFailure call");
      onFailure?.call("");
    });

    notifyListeners();
  }

  insertStepDataIntoPref() {
    AppLogger.logD("Insert last step data");
    Preference.setLastWalkSync(false);
    Preference.seWalkId(walkId);
    Preference.setTotalStep(totalSteps);
    Preference.setStartTime(startTime.toString());
  }

  checkEpochTime() {
    if (dashboardDataModel?.data?.epoch == false) {
      clearDashBoardData();
      showDialogExitAppForTime(
          title: "Device time not correct.",
          description: "Your device time is not correct please correct it.");
    } else if (dashboardDataModel?.data?.timezone == false) {
      clearDashBoardData();
      showDialogExitAppForTime(
          title: "Device country not correct.",
          description: "Your device country is not correct please correct it.");
    }
  }

  setWalkTime() {
    totalMinutes = int.parse(dashboardDataModel?.data?.totalDuration ?? "0");

    int totalDurationFromApi =
        int.parse(dashboardDataModel?.data?.totalDuration ?? "0");
    if (totalDurationFromApi < 360) {
      //Timer start from api time and send api call timer set
      walkHours =
          totalDurationFromApi ~/ 60; // ~ is the integer division operator
      walkMinutes = totalDurationFromApi % 60;
      walkSeconds = 0;
    } else {
      walkHours = 6;
    }

    AppLogger.logD("TotalMinutes => $totalMinutes");
    AppLogger.logD("Hour => $walkHours \n Minutes => $walkMinutes");
    setHorizontalProgressData();
    setCircularProgressData();
  }

  int getTotalWalKedTime() {
    int totalTime = (walkHours * 60) + walkMinutes;
    return totalTime;
  }

  void startWalkTimer() {
    walkTimer = Timer.periodic(Duration(seconds: 1), (Timer timer) {
      if (walkSeconds == 59) {
        walkSeconds = 0;
        if (walkMinutes == 59) {
          walkMinutes = 0;
          walkHours++;
        } else {
          walkMinutes++;
        }
      } else {
        walkSeconds++;
      }

      // Condition for stop walk when time limit is full

      if (getTotalWalKedTime() >= totalWalkMinuteForUserAdminSide) {
        onStopButtonClick();
        final service = FlutterBackgroundService();
        service.invoke("stopService");
      }

      DateTime now = DateTime.now();

      DateTime midnight = DateTime(now.year, now.month, now.day, 00, 00, 00);

      // Check if the current time is 12:00 AM then stop Api call
      if (now.hour == midnight.hour &&
          now.minute == midnight.minute &&
          now.second == midnight.second) {
        onStopButtonClick();
        AppLogger.logD("Midnight api call");
        final service = FlutterBackgroundService();
        service.invoke("stopService");
      }

      setHorizontalProgressData();
      setCircularProgressData();
      notifyListeners();
    });
  }

  onStartButtonClick({
    required ValueChanged<String> onSuccess,
    required ValueChanged<String> onFailure,
  }) async {
    if (await checkPermission() == true) {
      // Start Api call and set timer and send walk data timer

      notifyListeners();
      startWalkApi(onFailure: (msg) {
        onFailure.call("");
      }, onSuccess: (msg) {
        onSuccess.call("");
      });
    } else {
      showToast(
          "Go to Your App Setting and allow physical activity permission to start walk.");
    } // check permission and start pedometer
  }

  setDataAfterStartWalkSuccess() async {
    final service = FlutterBackgroundService();
    service.startService(); // start send data services

    startWalkTimer(); // For show time on dashboard screen

    // set walking
    isWalking = true;
    isGetInitialValue =
        false; // For get default pedometer and stop condition value

    //Added timer for send walk data
    apiTimerForSendWalkData =
        Timer.periodic(const Duration(seconds: 10), (timer) {
      // Call your function here
      AppLogger.logD('Function called at ${DateTime.now()}');

      stopTime = DateTime.now();

      // stopWalkApi(stopTime, "timer");
      stopWalkApi(stopTimeForApi: stopTime, from: "timer");
    });
  }

  onStopButtonClick() {
    apiTimerForSendWalkData?.cancel();
    isWalking = false;
    oldCompleteSteps = totalSteps;
    walkTimer?.cancel(); //Stop walk timer

    ///set Total minutes for onResume logic
    totalMinutes = (walkHours * 60) + walkMinutes;

    stopTime = DateTime.now();

    //  stopWalkApi(stopTime, "StopButtonClick");
    stopWalkApi(
        stopTimeForApi: stopTime,
        from: "StopButtonClick",
        onFailure: (msg) {
          //Store Value in Local Db

          // AppLogger.logD("Stored Value in local Db call");
          // _insertRecord();
        });
  }

  void onStepCount(StepCount event) {
    AppLogger.logD(event);

    if (isWalking == true) {
      if (isGetInitialValue == false) {
        startStep = event.steps;
        isGetInitialValue = true;
      }
      endStep = event.steps;
      newWalkStep = endStep - startStep;
      totalSteps = oldCompleteSteps + newWalkStep;
      notifyListeners();
      AppLogger.logD("Start value $startStep");
      AppLogger.logD("End value $endStep");
      AppLogger.logD("CalculatedStep $newWalkStep");
    }
    notifyListeners();
  }

  void onResumeApp() {
    verifyTimeApi();

    // if (isWalking == true) {
    //   DateTime now = DateTime.now();
    //
    //   // Calculate the difference
    //   Duration difference = now.difference(startTime!);
    //
    //   AppLogger.logD('Timer set walk is running');
    //
    //   int hour = difference.inHours;
    //   int minutes = difference.inMinutes.remainder(60);
    //   int second = difference.inSeconds.remainder(60);
    //
    //   int totalDiffMinutes = (hour * 60) + minutes;
    //
    //
    //   walkHours =
    //       (totalDiffMinutes) ~/ 60; // ~ is the integer division operator
    //   walkMinutes = (totalDiffMinutes) % 60;
    //   walkSeconds = second;
    //
    //   if (walkHours >= 6) {
    //     // when time is grether like 7,8 hour then set automatic set 6 hour
    //     walkHours = 6; // ~ is the integer division operator
    //     walkMinutes = 0;
    //     walkSeconds = 0;
    //   }
    //
    //   notifyListeners();
    //
    //   AppLogger.logD("Total Minutes $totalMinutes");
    // }
  }

  setWalkTimeOnResume() {
    if (isWalking == true) {
      DateTime now = DateTime.now();

      // Calculate the difference
      Duration difference = now.difference(startTime!);

      AppLogger.logD('Timer set walk is running');

      int hour = difference.inHours;
      int minutes = difference.inMinutes.remainder(60);
      int second = difference.inSeconds.remainder(60);

      int totalDiffMinutes = (hour * 60) + minutes;

      walkHours =
          (totalDiffMinutes) ~/ 60; // ~ is the integer division operator
      walkMinutes = (totalDiffMinutes) % 60;
      walkSeconds = second;

      if (walkHours >= 6) {
        // when time is grether like 7,8 hour then set automatic set 6 hour
        walkHours = 6; // ~ is the integer division operator
        walkMinutes = 0;
        walkSeconds = 0;
      }

      notifyListeners();

      AppLogger.logD("Total Minutes $totalMinutes");
    }
  }

  Future<void> verifyTimeApi() async {
    DateTime dateTime = DateTime.now();
    double epochTime = dateTime.toUtc().millisecondsSinceEpoch / 1000;

    AppLogger.logD("timeZoneOffset ${dateTime.timeZoneOffset.inMinutes}");
    AppLogger.logD("time1 $epochTime");

    isLoading = true;
    notifyListeners();

    VerifyUserTimeModel? verifyUserTimeModel;

    await NetworkCalls.verifyTimeApi(
            {"timezone": dateTime.timeZoneOffset.inMinutes, "epoch": epochTime})
        .then((value) {
      AppLogger.logD(value);
      if (value.success == true) {
        verifyUserTimeModel = value;
        if (verifyUserTimeModel?.data?.epoch == false) {
          clearDashBoardData();
          showDialogExitAppForTime(
              title: "Device time not correct.",
              description:
                  "Your device time is not correct please correct it.");
        } else if (verifyUserTimeModel?.data?.timezone == false) {
          clearDashBoardData();
          showDialogExitAppForTime(
              title: "Device country not correct.",
              description:
                  "Your device country is not correct please correct it.");
        } else {
          setWalkTimeOnResume();
        }

        isLoading = false;
        notifyListeners();
      } else {
        showdialogApiError(value.msg ?? "");
      }
    }).onError((error, stackTrace) {
      isLoading = false;

      notifyListeners();
    });
  }

  void setHorizontalProgressData() {
    //Formula for get
    //totalMinutes*100  /totalWalkMinutesForUser

    AppLogger.logD("Walk Hour  $walkHours");
    AppLogger.logD("WalkMinutes  $walkMinutes");

    double percentageValue = ((walkHours * 60) + walkMinutes) *
        100 /
        totalWalkMinuteForUserAdminSide;

    if (valueForHorizontalProgress <= 1.0) {
      var decimalProgress = percentageValue / 100; // for decimal percentage

      if (decimalProgress <= 1.0 && decimalProgress >= 0.0) {
        // if(decimalProgress <= 1.0 ){
        valueForHorizontalProgress = decimalProgress; // for decimal percentage
      }
    } else {
      valueForHorizontalProgress = 1.0;
    }
    AppLogger.logD("ValueForHorizontalProgress $valueForHorizontalProgress");
    //  notifyListeners();
  }

  void setCircularProgressData() {
    // double percentageValue = totalSteps  *100/10000;

    int maxStep = dashboardDataModel?.data?.maxSteps ?? 0;
    double percentageValue = totalSteps * 100 / maxStep;

    if (percentageValue < 100) {
      valueForCircularProgress = percentageValue;
    } else {
      valueForCircularProgress = 100.0;
    }
    AppLogger.logD("ValueForCircularProgress $valueForCircularProgress");
    //notifyListeners();
  }

  void onPedestrianStatusChanged(PedestrianStatus event) {
    AppLogger.logD(event);
    status = event.status;
    notifyListeners();
  }

  void onPedestrianStatusError(error) {
    AppLogger.logD('onPedestrianStatusError: $error');
    status = 'Pedestrian Status not available';
    AppLogger.logD(status);
    notifyListeners();
  }

  void onStepCountError(error) {
    AppLogger.logD('onStepCountError: $error');
    notifyListeners();
  }

  // Future<bool> checkPermission() async {
  //   PermissionStatus status = await Permission.activityRecognition.request();

  //   if (status.isGranted) {
  //     // Permission is already granted, proceed with using the pedometer
  //     initPlatformState();

  //     return true;
  //   } else {
  //     // Permission is not granted, request it
  //     AppLogger.logD("Permission Denied");
  //     return false;
  //   }
  // }
  Future<bool> checkPermission() async {
    PermissionStatus checkStatus = await Permission.activityRecognition.status;

    if (checkStatus.isGranted) {
      return true;
    } else {
      PermissionStatus status = await Permission.activityRecognition.request();

      if (status.isGranted) {
        // Permission is already granted, proceed with using the pedometer
        initPlatformState();
        return true;
      } else {
        // Permission is not granted, request it
        AppLogger.logD("Permission Denied");
        return false;
      }
    }
  }

  void initPlatformState() {
    _pedestrianStatusStream = Pedometer.pedestrianStatusStream;
    _pedestrianStatusStream
        .listen(onPedestrianStatusChanged)
        .onError(onPedestrianStatusError);
    _stepCountStream = Pedometer.stepCountStream;
    _stepCountStream.listen(onStepCount).onError(onStepCountError);

    //  if (!mounted) return;
  }

  void clearDashBoardData() {
    totalSteps = 0;
    oldCompleteSteps = 0;
    startStep = 0;
    endStep = 0;
    newWalkStep = 0;
    isWalking = false;
    isGetInitialValue = false;
    apiTimerForSendWalkData?.cancel();
    isLoading = true;

    //  DateTime? startTime;
    //  DateTime? stopTime;
    //  DashboardDataModel? dashboardDataModel;
    // StartWalkModel? startWalkModel;

    startTime = null;
    stopTime = null;

    dashboardDataModel = DashboardDataModel();
    startWalkModel = StartWalkModel();

    /// walk timer related var
    walkTimer?.cancel();
    walkHours = 0;
    walkMinutes = 0;
    walkSeconds = 0;
    totalMinutes = 0;
    startButtonShow = true;
    walkId = 0;
    valueForHorizontalProgress = 0.0;
    valueForCircularProgress = 0.0;

    final service = FlutterBackgroundService();
    service.invoke("stopService");

    AppLogger.logD("Clear dashboard data");
  }

// void _insertRecord() async {
//   // AppLogger.logD("Walk id ${startWalkModel?.data?.walkId ?? 0}");
//   AppLogger.logD("Walk id ${walkId ?? 0}");
//   AppLogger.logD("New steps $newWalkStep");
//   AppLogger.logD("totalSteps $totalSteps");
//   AppLogger.logD("startTime $startTime");
//
//   Map<String, dynamic> record = {
//     //  'id': startWalkModel?.data?.walkId,
//     'id': walkId,
//    // 'stepCount': newWalkStep,
//     'stepCount': totalSteps,
//     'startTime': startTime.toString(),
//     'stopTime': stopTime.toString()
//   };
//   int id = await dbHelper.insertRecord(record);
//   AppLogger.logD('Inserted record with id: $id');
// }
}
