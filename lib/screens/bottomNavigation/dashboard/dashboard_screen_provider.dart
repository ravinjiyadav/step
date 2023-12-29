import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_background_service/flutter_background_service.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:pedometer/pedometer.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:step_app/helper/database_helper.dart';
import 'package:step_app/logger/app_logger.dart';
import 'package:step_app/networking/network_calls.dart';
import 'package:step_app/networking/uitil_function.dart';
import 'package:step_app/screens/bottomNavigation/dashboard/model/start_walk_model.dart';
import 'package:step_app/screens/bottomNavigation/dashboard/model/verify_user_time_model.dart';
import 'package:step_app/user_controller/user_controller.dart';
import 'package:step_app/utilities/common_method.dart';
import 'package:step_app/utilities/shared_preference.dart';
import 'model/dashboard_data_model.dart';

class DashBoardScreenProvider extends ChangeNotifier {
  final dbHelper = DatabaseHelper();
  final int totalWalkMinuteForUserAdminSide = 360;

  late Stream<StepCount> _stepCountStream;
  late Stream<PedestrianStatus> _pedestrianStatusStream;
  String status = 'stopped';

  int totalSteps = 0;
//  int oldCompleteSteps = 0;
  int startStep = 0;
  int endStep = 0;

 // int newWalkStep = 0;

  bool isWalking = false;
  bool isGetStartStepValue = false;

  Timer? apiTimerForSendWalkData;
  bool isLoading = true;
  DateTime? startTime;

 // DateTime? stopTime;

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


  ///new
  DatabaseHelper databaseHelper = DatabaseHelper();

  static final UserController _userController = Get.find();

   String? insertedId;
   int? userId;
  DashBoardScreenProvider() {
    AppLogger.logD("Provider init called");
  }

  dashboardApiCallOrNot() {

  userId =  _userController.userData.value.userId;

  AppLogger.logD("User id $userId");
  getRecord();

    if (isWalking == false) {
      dashboardGetDataApi();
    }

  }

  getRecord() async {

    List<Map<String, dynamic>> getRecord = await databaseHelper.getRecordsForToday();
    AppLogger.logD("==============");
    AppLogger.logD("getRecord all for today  $getRecord");
    AppLogger.logD("======================");
    AppLogger.logD("getRecord length for today ${getRecord.length}");

  }

  Future<void> _insertRecord() async {

   int epochTime =  CommonMethod.getEpochTime(DateTime.now());

    String id = "$epochTime$userId";

    String date = CommonMethod.getDateFromDateTimeNow(DateTime.now() );


    Map<String, dynamic> record = {
      'recordId': id,
      'date': date,
      'startSteps': startStep.toString(),
      'endSteps': startStep.toString(),
      'steps': "0"
    };

   try{
     await databaseHelper.insertRecord(record);
     insertedId = id;
   }catch(e){
     AppLogger.logD(e.toString());
   }

    AppLogger.logD("insertRecord id $insertedId");




  }

  Future<void> _updateRecord() async {
   // endStep = 40;

    List<Map<String, dynamic>> records = await databaseHelper.getRecordsForToday();
    if (records.isNotEmpty) {

      int stepDifference = endStep - startStep;

      Map<String, dynamic> updatedValues = {
        'endSteps': endStep.toString(),
        'steps': stepDifference.toString()
      };
      AppLogger.logD("Update record query call");
      AppLogger.logD("stepDifference ${stepDifference}");
      AppLogger.logD("insertedId ${insertedId}");

      await databaseHelper.updateRecord(insertedId ?? "0", updatedValues);
    }
  }

  getTotalStepFromDb() async {

    totalSteps = await databaseHelper.getTodayTotalStepSum();
    AppLogger.logD("Total step for db $totalSteps");

    List<Map<String, dynamic>> getRecord = await databaseHelper.getRecordsForToday();
    List<Map<String, dynamic>> allgetRecord = await databaseHelper.getAllRecords();

    // AppLogger.logD("GetRecord Today $getRecord");
    // AppLogger.logD("getRecord All $allgetRecord");
    notifyListeners();

  }

  String deviceName = "";

  getDeviceName() async {

   deviceName = await CommonMethod.getDeviceName();

   AppLogger.logD("Device Name is $deviceName");


  }


  insertUpdateRecord() async {
    if (insertedId == null) {
      AppLogger.logD("Method Name Insert Record call");
      await  _insertRecord();
    } else {
      AppLogger.logD("Method Name Update Record call");
      await  _updateRecord();
    }

    getTotalStepFromDb();
  }

  Future<void> dashboardGetDataApi() async {
    dashboardDataModel = DashboardDataModel();
    isLoading = true;

    AppLogger.logD("Dashboard Api is called");
    AppLogger.logD("Current Time millisecondsSinceEpoch");

    DateTime dateTime = DateTime.now();

    double time = dateTime
        .toUtc()
        .millisecondsSinceEpoch / 1000;
    int epochTime = time.toInt();

    await NetworkCalls.dashboardDataApi(queryParameter: {
      "epoch": epochTime,
      "timezone": dateTime.timeZoneOffset.inMinutes
    }).then((value) {
      if (value.success == true) {
        dashboardDataModel = value;

        // oldCompleteSteps =
        //     int.parse(dashboardDataModel?.data?.totalsteps ?? "0");
      //  totalSteps = int.parse(dashboardDataModel?.data?.totalsteps ?? "0");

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


        sendDataAfter6HourApi();


        //sync data logic
      //  syncDataLogic();
      }
    } else {
      //new code
      final service = FlutterBackgroundService();
      service.invoke("stopService");

      //new start button
      startButtonShow = true;
      // notifyListeners();

    }
  }

  Future<void> startWalkApi({
    required ValueChanged<String> onSuccess,
    required ValueChanged<String> onFailure,
  }) async {
    startWalkModel = StartWalkModel();
    startTime = DateTime.now();

   // newWalkStep = 0;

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

  updateWalkApi({
    required String? from,
    ValueChanged<String>? onFailure,
  }) async {
    AppLogger.logD("Walk id $walkId");
    AppLogger.logD("Total steps $totalSteps");


    AppLogger.logD("Update walk Api Call");

    // String binaryString1 = (totalSteps * 18).toRadixString(2);
    // String binaryString2 = (totalSteps * 25).toRadixString(2);

    // await NetworkCalls.stopWalkApi({
    //   "id": walkId,
    //   // "step_count": [binaryString1, binaryString2],
    //   "step_count2": totalSteps,
    //   "start": startTime.toString(),
    //   "stop": stopTimeForApi.toString()
    // })


    List<Map<String, dynamic>> getRecord = await databaseHelper.getRecordsForToday();

    await NetworkCalls.updatestepcount({
        "walkId": walkId,
        "deviceName": deviceName,
        "totalSteps": totalSteps,
        "logs": getRecord
    }).then((value) {

      AppLogger.logD("Response update walk api == ");
      AppLogger.logD(value.toJson());
      if (value.success == true) {
      //  Preference.setLastWalkSync(true);
      } else {
       // insertStepDataIntoPref();
        onFailure?.call("");
        if (from == "StopButtonClick") {
          showdialogApiError(value.msg ?? "");

          ///Here sqlite use
        }
      }
    }).onError((error, stackTrace) {
    //  insertStepDataIntoPref();

      AppLogger.logD("On Error onFailure call");
      onFailure?.call("");
    });

    notifyListeners();
  }


  sendDataAfter6HourApi() async {
    AppLogger.logD("Walk id $walkId");
    AppLogger.logD("Total steps $totalSteps");


    AppLogger.logD("Stop Api Call");


    List<Map<String, dynamic>> getRecord = await databaseHelper.getRecordsForToday();

    await NetworkCalls.syncfinalstepcount({
      "walkId": walkId,
      "deviceName": deviceName,
      "totalSteps": totalSteps,
      "logs": getRecord
    }).then((value) {
      AppLogger.logD("Response syncFinalStepCount Api == ");
      AppLogger.logD(value.toJson());
      if (value.success == true) {

      } else {

      }
    }).onError((error, stackTrace) {

      AppLogger.logD("On Error onFailure call");

    });

    notifyListeners();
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
    notifyListeners();
    startWalkApi(onFailure: (msg) {
      onFailure.call("");
    }, onSuccess: (msg) {
      onSuccess.call("");
    });
  }

  setDataAfterStartWalkSuccess() async {
    // set walking
    isWalking = true;
    isGetStartStepValue = false; // For get default pedometer and stop condition value
    insertedId = null; // for 12pm app not close and start walk create new insert id for next day

    final service = FlutterBackgroundService();
    service.startService(); // start send data services

    startWalkTimer(); // For show time on dashboard screen

    //Added timer for send walk data
    apiTimerForSendWalkData =
    //  Timer.periodic(const Duration(seconds: 10), (timer) {
   // Timer.periodic(const Duration(minutes: 5), (timer) {
    Timer.periodic(const Duration(minutes: 2), (timer) {
      // Call your function here
      AppLogger.logD('Function called at ${DateTime.now()}');

    //  stopTime = DateTime.now();

      updateWalkApi(from: "timer");
    });
  }

  onStopButtonClick() {
    apiTimerForSendWalkData?.cancel();
    isWalking = false;
  //  oldCompleteSteps = totalSteps;
    walkTimer?.cancel(); //Stop walk timer

    ///set Total minutes for onResume logic
    totalMinutes = (walkHours * 60) + walkMinutes;

  //  stopTime = DateTime.now();

    //  stopWalkApi(stopTime, "StopButtonClick");
    updateWalkApi(
        from: "StopButtonClick",
        onFailure: (msg) {

        });
  }

  void onStepCount(StepCount event) {
    AppLogger.logD(event);

    AppLogger.logD("On Step count");

    if (isWalking == true) {
      if (isGetStartStepValue == false) {
        startStep = event.steps;
        isGetStartStepValue = true;
      }

      endStep = event.steps;

      insertUpdateRecord();
      notifyListeners();
      AppLogger.logD("Start value $startStep");
      AppLogger.logD("End value $endStep");
    //  AppLogger.logD("CalculatedStep $newWalkStep");
      AppLogger.logD("Pedometer Steps ${event.steps}");
    }

    notifyListeners();
  }

  void onResumeApp() {
    setWalkTimeOnResume();
    verifyTimeApi();
  }

  setWalkTimeOnResume() {
    if (isWalking == true) {
      DateTime now = DateTime.now();

      AppLogger.logD("Current time is $now");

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
    double epochTime = dateTime
        .toUtc()
        .millisecondsSinceEpoch / 1000;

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
        }
        // else {
        //   setWalkTimeOnResume();
        // }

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

    //  AppLogger.logD("Walk Hour  $walkHours");
    //  AppLogger.logD("WalkMinutes  $walkMinutes");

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
    //  AppLogger.logD("ValueForHorizontalProgress $valueForHorizontalProgress");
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
    // AppLogger.logD("ValueForCircularProgress $valueForCircularProgress");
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


  Future<bool> checkPermission() async {
    if (Platform.isAndroid) {
      PermissionStatus checkStatus =
      await Permission.activityRecognition.status;
      if (checkStatus.isGranted) {
        return true;
      } else {
        PermissionStatus status =
        await Permission.activityRecognition.request();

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
    } else {
      //because in ios not use activityRecognition
      return true;
    }
  }

  void initPlatformState() {
    AppLogger.logD("Pedometer init");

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
  //  oldCompleteSteps = 0;
    startStep = 0;
    endStep = 0;
  //  newWalkStep = 0;
    isWalking = false;
    isGetStartStepValue = false;
    apiTimerForSendWalkData?.cancel();
    isLoading = true;

    startTime = null;
  //  stopTime = null;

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

    insertedId = null;

    final service = FlutterBackgroundService();
    service.invoke("stopService");

    AppLogger.logD("Clear dashboard data");


  }

}
