import 'package:flutter/cupertino.dart';
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_background_service/flutter_background_service.dart';
import 'package:pedometer/pedometer.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:step_app/helper/database_helper.dart';
import 'package:step_app/networking/network_calls.dart';
import 'package:step_app/networking/uitil_function.dart';
import 'package:step_app/screens/bottomNavigation/dashboard/model/start_walk_model.dart';
import 'package:step_app/utilities/common_method.dart';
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

  bool shouldCallApiFunction = true;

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

  bool isStatButtonLoading = true;

  bool startButtonShow = true;

  int walkId = 0;

  DashBoardScreenProvider() {
    print("Provider init called");
  }

  dashboardApiCallOrNot() {
    if (isWalking == false) {
      dashboardGetDataApi();
    }
  }

  Future<void> dashboardGetDataApi() async {
    dashboardDataModel = DashboardDataModel();
    isLoading = true;
    print("Dashboard Api is called");

    print("Current Time millisecondsSinceEpoch");
    double time = DateTime.now().toUtc().millisecondsSinceEpoch / 1000;

    int mobileTime = time.toInt();

    await NetworkCalls.dashboardDataApi(queryParameter: {"epoch": mobileTime})
        .then((value) {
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
      }
    }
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

        isStatButtonLoading = false;

        onSuccess.call("");

        setDataAfterStartWalkSuccess(); // Set data like start timer,isWalking = true etc.
      } else {
        isStatButtonLoading = false;
        onFailure.call("");
        showdialogApiError(value.msg ?? "");
      }
    }).onError((error, stackTrace) {
      isStatButtonLoading = false;
      notifyListeners();
    });
    isStatButtonLoading = false;

    notifyListeners();
  }

  stopWalkApi({
    required DateTime? stopTimeForApi,
    required String? from,
    ValueChanged<String>? onFailure,
  }) async {
    print("Walk id ${walkId}");
    print("New steps $newWalkStep");
    print("New steps $totalSteps");
    print("startTime $startTime");
    print("stopTime $stopTimeForApi");

    print("Stop Api Call");

    // String binaryString1 = (newWalkStep * 18).toRadixString(2);
    // String binaryString2 = (newWalkStep * 25).toRadixString(2);

    String binaryString1 = (totalSteps * 18).toRadixString(2);
    String binaryString2 = (totalSteps * 25).toRadixString(2);

    await NetworkCalls.stopWalkApi({
      // "id": startWalkModel?.data?.walkId ?? 0,
      "id": walkId,
      "step_count": [binaryString1, binaryString2],
      "start": startTime.toString() ?? "",
      "stop": stopTimeForApi.toString() ?? ""
    }).then((value) {
      if (value.success == true) {
      } else {
        onFailure?.call("");
        if (from == "StopButtonClick") {
          showdialogApiError(value.msg ?? "");

          ///Here sqlite use
        }
      }
    }).onError((error, stackTrace) {
      print("On Error onFailure call");
      onFailure?.call("");
    });

    notifyListeners();
  }

  checkEpochTime() {
    if (dashboardDataModel?.data?.timediff == false) {
      print("Show dialog and cloase the app");

      dashboardDataModel = DashboardDataModel();
      notifyListeners();
      showDialogExitAppForTime();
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
    // walkHours = totalMinutes ~/ 60; // ~ is the integer division operator
    // walkMinutes = totalMinutes % 60;
    // walkSeconds = 0;
    print("totalMinutes => $totalMinutes");
    print("Hour => $walkHours \n Minutes => $walkMinutes");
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

      // print("Now  $now");
      // print("Midnight $midnight");
      // print("Compare ${now.hour == midnight.hour && now.minute == midnight.minute && now.second == midnight.second}");

      // Check if the current time is 12:00 AM then stop Api call
      if (now.hour == midnight.hour &&
          now.minute == midnight.minute &&
          now.second == midnight.second) {
        onStopButtonClick();
        print("Midnight api call");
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

      isStatButtonLoading = true;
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
      print('Function called at ${DateTime.now()}');

      //    CommonMethod.showSuccessToast(msg: "Send Data Api Called $newWalkStep");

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

          print("Stored Value in local Db call");
          _insertRecord();
        });
  }

  void _insertRecord() async {
    // print("Walk id ${startWalkModel?.data?.walkId ?? 0}");
    print("Walk id ${walkId ?? 0}");
    print("New steps $newWalkStep");
    print("totalSteps $totalSteps");
    print("startTime $startTime");

    Map<String, dynamic> record = {
      //  'id': startWalkModel?.data?.walkId,
      'id': walkId,
     // 'stepCount': newWalkStep,
      'stepCount': totalSteps,
      'startTime': startTime.toString(),
      'stopTime': stopTime.toString()
    };
    int id = await dbHelper.insertRecord(record);
    print('Inserted record with id: $id');
  }

  void onStepCount(StepCount event) {
    print(event);

    if (isWalking == true) {
      if (isGetInitialValue == false) {
        startStep = event.steps;
        isGetInitialValue = true;
      }
      endStep = event.steps;
      newWalkStep = endStep - startStep;
      totalSteps = oldCompleteSteps + newWalkStep;
      notifyListeners();
      print("start value $startStep");
      print("end value $endStep");
      print("calculatedStep $newWalkStep");
    }
    notifyListeners();
  }

  void onResumeApp() {
    if (isWalking == true) {
      DateTime now = DateTime.now();

      // Calculate the difference
      Duration difference = now.difference(startTime!);

      print('Timer set walk is running');

      int hour = difference.inHours;
      int minutes = difference.inMinutes.remainder(60);
      int second = difference.inSeconds.remainder(60);

      int totalDiffMinutes = (hour * 60) + minutes;

      //Old Logic for different hour me add total time becase walk start multipale time
      // walkHours = (totalMinutes + totalDiffMinutes) ~/ 60; // ~ is the integer division operator
      // walkMinutes = (totalMinutes + totalDiffMinutes) % 60;
      // walkSeconds = second;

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

      print("Total Minutes $totalMinutes");
    }
  }

  double valueForHorizontalProgress = 0.0;

  void setHorizontalProgressData() {
    //Formula for get
    //totalMinutes*100  /totalWalkMinutesForUser

    print("walk Hour $walkHours");
    print("walkMinutes $walkMinutes");

    double percentageValue =
        ((walkHours * 60) + walkMinutes) * 100 / totalWalkMinuteForUserAdminSide;

    if (valueForHorizontalProgress <= 1.0) {
      var decimalProgress = percentageValue / 100; // for decimal percentage

      if (decimalProgress <= 1.0 && decimalProgress >= 0.0) {
        // if(decimalProgress <= 1.0 ){
        valueForHorizontalProgress = decimalProgress; // for decimal percentage
      }
    } else {
      valueForHorizontalProgress = 1.0;
    }
    print("valueForHorizontalProgress $valueForHorizontalProgress");
    //  notifyListeners();
  }

  double valueForCircularProgress = 0.0;

  void setCircularProgressData() {
    // double percentageValue = totalSteps  *100/10000;

    int maxStep = dashboardDataModel?.data?.maxSteps ?? 0;
    double percentageValue = totalSteps * 100 / maxStep;

    if (percentageValue < 100) {
      valueForCircularProgress = percentageValue;
    } else {
      valueForCircularProgress = 100.0;
    }
    print("valueForCircularProgress $valueForCircularProgress");
    //notifyListeners();
  }

  void onPedestrianStatusChanged(PedestrianStatus event) {
    print(event);
    status = event.status;
    notifyListeners();
  }

  void onPedestrianStatusError(error) {
    print('onPedestrianStatusError: $error');
    status = 'Pedestrian Status not available';
    print(status);
    notifyListeners();
  }

  void onStepCountError(error) {
    print('onStepCountError: $error');
    notifyListeners();
  }

  Future<bool> checkPermission() async {
    PermissionStatus status = await Permission.activityRecognition.request();

    if (status.isGranted) {
      // Permission is already granted, proceed with using the pedometer
      initPlatformState();

      return true;
    } else {
      // Permission is not granted, request it
      print("Permision denied");
      return false;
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
}
