// ignore_for_file: prefer_const_literals_to_create_immutables, prefer_const_constructors
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_connect/http/src/utils/utils.dart';
import 'package:getwidget/components/progress_bar/gf_progress_bar.dart';
import 'package:getwidget/getwidget.dart';
import 'package:provider/provider.dart';
import 'package:simple_circular_progress_bar/simple_circular_progress_bar.dart';
import 'package:step_app/screens/bottomNavigation/dashboard/dashboard_screen_provider.dart';
import 'package:step_app/routes/app_routes.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/enum.dart';
import 'package:step_app/utilities/image_utility.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/utilities/text_size_utility.dart';
import 'package:step_app/widgets/buttons/custom_button.dart';

class DashBoardScreen extends StatelessWidget {
  const DashBoardScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    double? valueNotifer = 2.0;
    return Scaffold(
        body: Container(
            width: getWidth(),
            decoration: BoxDecoration(
                image: DecorationImage(
                    image: ExactAssetImage(
                      ImageUtility.dashboardBg,
                    ),
                    fit: BoxFit.cover)),
            child: SafeArea(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        InkWell(
                          onTap: () {
                            Routes.settingScreen();
                          },
                          child: SizedBox(
                            width: 24.w,
                            child: Image.asset(ImageUtility.settingIcon),
                          ),
                        ),
                        SizedBox(
                          width: 24.w,
                          child: Image.asset(ImageUtility.userProfileIicon),
                        ),
                      ],
                    ),
                    SizedBox(
                      height: 34.h,
                    ),
                    Container(
                      height: 227.h,
                      width: 227.w,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: LinearGradient(
                            colors: ColorUtility.borderButtonColor20opacity),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Stack(
                            children: [
                              CircleAvatar(
                                backgroundColor: Colors.white,
                                radius: 82.0,
                                child: GFProgressBar(
                                  percentage: 0.5,
                                  fromRightToLeft: false,
                                  lineHeight: 50.0,
                                  circleWidth: 7.0,
                                  onProgressChanged: (val) {},
                                  radius: 180,
                                  type: GFProgressType.circular,
                                  backgroundColor: Colors.transparent,
                                  linearGradient: LinearGradient(
                                    colors: ColorUtility.circleGradientColor,
                                    // begin:
                                  ),
                                ),
                              ),
                              Positioned(
                                  top: 25.h,
                                  left: 25.w,
                                  child: Column(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      sizedboxheight(15),
                                      Text(
                                        "6,050",
                                        style: StyleUtility
                                            .ts24white600SoroFBF8FF
                                            .copyWith(
                                                color:
                                                    ColorUtility.color0D0D0E),
                                      ),
                                      sizedboxheight(5),
                                      Text(
                                        "/10,000",
                                        style: StyleUtility
                                            .ts16white400SoroFBF8FF
                                            .copyWith(
                                                color:
                                                    ColorUtility.color2F3034),
                                      ),
                                      sizedboxheight(10),
                                      Text(
                                        "450 Steps Left",
                                        style: StyleUtility.ts12white400Soro
                                            .copyWith(
                                                color:
                                                    ColorUtility.color2F3034),
                                      )
                                    ],
                                  ))
                            ],
                          ),
                        ],
                      ),
                    ),
                    SizedBox(
                      height: 24.h,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        containerTimer("01", ColorUtility.color0D0D0E, "Hours"),
                        sizedboxGetwidth(0.04),
                        containerTimer(
                            "46", ColorUtility.color0D0D0E, "Minute"),
                        sizedboxGetwidth(0.04),
                        containerTimer("23", ColorUtility.color20CA3B, "Second")
                      ],
                    ),
                    SizedBox(
                      height: 24.h,
                    ),
                    GFProgressBar(
                      padding: EdgeInsets.only(right: 45.w, left: 45.w),
                      percentage: 0.5,
                      fromRightToLeft: false,
                      lineHeight: 7.0,
                      // circleWidth: 7.0,
                      onProgressChanged: (val) {},
                      radius: 180,
                      type: GFProgressType.linear,
                      backgroundColor: Colors.white,
                      linearGradient: LinearGradient(
                        colors: ColorUtility.blueGradientColor,
                        // begin:
                      ),
                    ),
                    SizedBox(height: 10.h,),
                    Padding(
                      padding: const EdgeInsets.only(right:45.0),
                      child: Align(
                        alignment: Alignment.centerRight,
                        child: Text(
                          "6 Hours",
                          style: StyleUtility.ts14white400Soro
                              .copyWith(color: ColorUtility.colorE8E8E8),
                        ),
                      ),
                    ),
                    SizedBox(
                      height: 24.h,
                    ),
                    CustomButton(buttonText: "Start"),
                    SizedBox(
                      height: 24.h,
                    ),
                    Container(
                      height: 48,
                      alignment: Alignment.center,
                      width: 343.w,
                      decoration: BoxDecoration(
                          color: ColorUtility.colorFBF8FF,
                          borderRadius: BorderRadius.circular(8.0)),
                      child: Text(
                        "Stop",
                        style: StyleUtility.soraRegular2F3034TextStyle.copyWith(
                            color: ColorUtility.colorFC2E2E,
                            fontSize: TextSizeUtility.textSize16),
                      ),
                    ),
                    SizedBox(
                      height: 24.h,
                    ),
                    CustomButton(
                      buttonText: "Claim Your Reward",
                      buttonType: ButtonType.borderType,
                    )
                  ],
                ),
              ),
            )));
  }
}

Widget containerTimer(text, color, textName) {
  return Column(
    children: [
      Container(
        alignment: Alignment.center,
        width: 48.w,
        height: 48.h,
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8.0),
            color: ColorUtility.colorDBDBDB),
        child: Text(
          text,
          style: StyleUtility.soraRegular2F3034TextStyle
              .copyWith(color: color, fontSize: TextSizeUtility.textSize24),
        ),
      ),
      sizedboxGetheight(0.02),
      Text(
        textName,
        style: StyleUtility.soraRegular2F3034TextStyle.copyWith(
            color: ColorUtility.colorE8E8E8,
            fontSize: TextSizeUtility.textSize14),
      )
    ],
  );
}

class DashBoardScreen1 extends StatefulWidget {
  const DashBoardScreen1({super.key});

  @override
  _DashBoardScreen1State createState() => _DashBoardScreen1State();
}

class _DashBoardScreen1State extends State<DashBoardScreen1> {
  // late Stream<StepCount> _stepCountStream;
  // late Stream<PedestrianStatus> _pedestrianStatusStream;
  // String _status = '?', _steps = '?';
  //
  // bool isGetInitialValue = false;
  // int pedometerInitialValue = 0;
  //
  // ////////
  //
  // Timer? apiTimer;
  //
  // bool shouldCallApiFunction = true;

//  HomeScreenProvider homeProvider = HomeScreenProvider();
  // HomeScreenProvider provider = Provider.of(context,listen: false);

  @override
  void initState() {
    super.initState();

    // var homeProvider =  Provider.of(context,listen: false);
    //  homeProvider = Provider.of<HomeScreenProvider>(context, listen: false);

    context.read<DashBoardScreenProvider>().getV();

    //  homeProvider.checkPermission();
  }

  // addTimerForApiCall() {
  //   apiTimer = Timer.periodic(Duration(seconds: 5), (timer) {
  //     // Call your function here
  //     print('Function called at ${DateTime.now()}');
  //     CommonMethod.showSuccessToast(msg: "Api Called", context: context);
  //   });
  // }
  //
  // void onStepCount(StepCount event) {
  //   print(event);
  //   setState(() {
  //     if (isGetInitialValue == false) {
  //       pedometerInitialValue = event.steps;
  //       isGetInitialValue = true;
  //     }
  //     //   _steps = event.steps.toString();
  //
  //     var calculatedStep = event.steps - pedometerInitialValue;
  //     _steps = calculatedStep.toString();
  //   });
  // }
  //
  // void onPedestrianStatusChanged(PedestrianStatus event) {
  //   print(event);
  //   setState(() {
  //     _status = event.status;
  //   });
  // }
  //
  // void onPedestrianStatusError(error) {
  //   print('onPedestrianStatusError: $error');
  //   setState(() {
  //     _status = 'Pedestrian Status not available';
  //   });
  //   print(_status);
  // }
  //
  // void onStepCountError(error) {
  //   print('onStepCountError: $error');
  //   setState(() {
  //     _steps = 'Step Count not available';
  //   });
  // }
  //
  // Future<void> checkPermission() async {
  //   // PermissionStatus status = await Permission.activityRecognition.status;
  //   PermissionStatus status = await Permission.activityRecognition.request();
  //
  //   if (status.isGranted) {
  //     // Permission is already granted, proceed with using the pedometer
  //
  //     initPlatformState();
  //   } else {
  //     // Permission is not granted, request it
  //   }
  // }
  //
  // void initPlatformState() {
  //   _pedestrianStatusStream = Pedometer.pedestrianStatusStream;
  //   _pedestrianStatusStream
  //       .listen(onPedestrianStatusChanged)
  //       .onError(onPedestrianStatusError);
  //
  //   _stepCountStream = Pedometer.stepCountStream;
  //   _stepCountStream.listen(onStepCount).onError(onStepCountError);
  //
  //   if (!mounted) return;
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Consumer<DashBoardScreenProvider>(
          builder: (context, provider, child) {
        return Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              GestureDetector(
                  onTap: () {
                    // Navigator.pushNamed(context, RouteName.settingScreen);
                    Routes.settingScreen();
                  },
                  child: Icon(
                    Icons.settings,
                    size: 32,
                  )),
              SizedBox(
                height: 25,
              ),
              Text(
                'Steps Taken',
                style: TextStyle(fontSize: 30),
              ),
              Text(
                provider.steps,
                style: TextStyle(fontSize: 60),
              ),
              Divider(
                height: 100,
                thickness: 0,
                color: Colors.white,
              ),
              Text(
                'Pedestrian Status',
                style: TextStyle(fontSize: 20),
              ),
              Icon(
                provider.status == 'walking'
                    ? Icons.directions_walk
                    : provider.status == 'stopped'
                        ? Icons.accessibility_new
                        : Icons.error,
                size: 50,
              ),
              Center(
                child: Text(
                  provider.status,
                  style: provider.status == 'walking' ||
                          provider.status == 'stopped'
                      ? TextStyle(fontSize: 20)
                      : TextStyle(fontSize: 20, color: Colors.red),
                ),
              ),
              Text(""),
              ElevatedButton(
                //     disabledColor: Colors.red,
                // disabledTextColor: Colors.black,

                onPressed: () {
                  setState(() {
                    provider.addTimerForApiCall();
                  });
                },
                child: const Text('Start Button'),
              ),
              ElevatedButton(
                //     disabledColor: Colors.red,
                // disabledTextColor: Colors.black,

                onPressed: () {
                  setState(() {
                    //  shouldCallApiFunction = false; // Set shouldCallFunction to false to stop function calls
                    provider.apiTimer
                        ?.cancel(); // Cancel the timer if it's running
                  });
                },
                child: const Text('Stop Button'),
              ),
              ElevatedButton(
                //     disabledColor: Colors.red,
                // disabledTextColor: Colors.black,

                onPressed: () {},
                child: const Text('Navigate'),
              ),
              ElevatedButton(
                //     disabledColor: Colors.red,
                // disabledTextColor: Colors.black,

                onPressed: () {
                  provider.updateV();
                },
                child: const Text('ChangeValue'),
              ),
            ],
          ),
        );
      }),
    );
  }
}
// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import 'package:step_app/dashboard/dashboard_screen_provider.dart';
// import 'package:step_app/routes/app_routes.dart';
// import 'package:step_app/routes/route_name.dart';

// class DashBoardScreen extends StatefulWidget {
//   const DashBoardScreen({super.key});

//   @override
//   _DashBoardScreenState createState() => _DashBoardScreenState();
// }

// class _DashBoardScreenState extends State<DashBoardScreen> {
//   // late Stream<StepCount> _stepCountStream;
//   // late Stream<PedestrianStatus> _pedestrianStatusStream;
//   // String _status = '?', _steps = '?';
//   //
//   // bool isGetInitialValue = false;
//   // int pedometerInitialValue = 0;
//   //
//   // ////////
//   //
//   // Timer? apiTimer;
//   //
//   // bool shouldCallApiFunction = true;

// //  HomeScreenProvider homeProvider = HomeScreenProvider();
//   // HomeScreenProvider provider = Provider.of(context,listen: false);

//   @override
//   void initState() {
//     super.initState();

//     // var homeProvider =  Provider.of(context,listen: false);
//     //  homeProvider = Provider.of<HomeScreenProvider>(context, listen: false);

//     context.read<DashBoardScreenProvider>().getV();

//     //  homeProvider.checkPermission();
//   }

//   // addTimerForApiCall() {
//   //   apiTimer = Timer.periodic(Duration(seconds: 5), (timer) {
//   //     // Call your function here
//   //     print('Function called at ${DateTime.now()}');
//   //     CommonMethod.showSuccessToast(msg: "Api Called", context: context);
//   //   });
//   // }
//   //
//   // void onStepCount(StepCount event) {
//   //   print(event);
//   //   setState(() {
//   //     if (isGetInitialValue == false) {
//   //       pedometerInitialValue = event.steps;
//   //       isGetInitialValue = true;
//   //     }
//   //     //   _steps = event.steps.toString();
//   //
//   //     var calculatedStep = event.steps - pedometerInitialValue;
//   //     _steps = calculatedStep.toString();
//   //   });
//   // }
//   //
//   // void onPedestrianStatusChanged(PedestrianStatus event) {
//   //   print(event);
//   //   setState(() {
//   //     _status = event.status;
//   //   });
//   // }
//   //
//   // void onPedestrianStatusError(error) {
//   //   print('onPedestrianStatusError: $error');
//   //   setState(() {
//   //     _status = 'Pedestrian Status not available';
//   //   });
//   //   print(_status);
//   // }
//   //
//   // void onStepCountError(error) {
//   //   print('onStepCountError: $error');
//   //   setState(() {
//   //     _steps = 'Step Count not available';
//   //   });
//   // }
//   //
//   // Future<void> checkPermission() async {
//   //   // PermissionStatus status = await Permission.activityRecognition.status;
//   //   PermissionStatus status = await Permission.activityRecognition.request();
//   //
//   //   if (status.isGranted) {
//   //     // Permission is already granted, proceed with using the pedometer
//   //
//   //     initPlatformState();
//   //   } else {
//   //     // Permission is not granted, request it
//   //   }
//   // }
//   //
//   // void initPlatformState() {
//   //   _pedestrianStatusStream = Pedometer.pedestrianStatusStream;
//   //   _pedestrianStatusStream
//   //       .listen(onPedestrianStatusChanged)
//   //       .onError(onPedestrianStatusError);
//   //
//   //   _stepCountStream = Pedometer.stepCountStream;
//   //   _stepCountStream.listen(onStepCount).onError(onStepCountError);
//   //
//   //   if (!mounted) return;
//   // }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Consumer<DashBoardScreenProvider>(
//           builder: (context, provider, child) {
//         return Center(
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: <Widget>[
//               GestureDetector(
//                   onTap: () {
//                     // Navigator.pushNamed(context, RouteName.settingScreen);
//                     Routes.settingScreen();
//                   },
//                   child: Icon(
//                     Icons.settings,
//                     size: 32,
//                   )),
//               SizedBox(
//                 height: 25,
//               ),
//               Text(
//                 'Steps Taken',
//                 style: TextStyle(fontSize: 30),
//               ),
//               Text(
//                 provider.steps,
//                 style: TextStyle(fontSize: 60),
//               ),
//               Divider(
//                 height: 100,
//                 thickness: 0,
//                 color: Colors.white,
//               ),
//               Text(
//                 'Pedestrian Status',
//                 style: TextStyle(fontSize: 20),
//               ),
//               Icon(
//                 provider.status == 'walking'
//                     ? Icons.directions_walk
//                     : provider.status == 'stopped'
//                         ? Icons.accessibility_new
//                         : Icons.error,
//                 size: 50,
//               ),
//               Center(
//                 child: Text(
//                   provider.status,
//                   style: provider.status == 'walking' ||
//                           provider.status == 'stopped'
//                       ? TextStyle(fontSize: 20)
//                       : TextStyle(fontSize: 20, color: Colors.red),
//                 ),
//               ),
//               Text(""),
//               ElevatedButton(
//                 //     disabledColor: Colors.red,
//                 // disabledTextColor: Colors.black,

//                 onPressed: () {
//                   setState(() {
//                     provider.addTimerForApiCall();
//                   });
//                 },
//                 child: const Text('Start Button'),
//               ),
//               ElevatedButton(
//                 //     disabledColor: Colors.red,
//                 // disabledTextColor: Colors.black,

//                 onPressed: () {
//                   setState(() {
//                     //  shouldCallApiFunction = false; // Set shouldCallFunction to false to stop function calls
//                     provider.apiTimer
//                         ?.cancel(); // Cancel the timer if it's running
//                   });
//                 },
//                 child: const Text('Stop Button'),
//               ),
//               ElevatedButton(
//                 //     disabledColor: Colors.red,
//                 // disabledTextColor: Colors.black,

//                 onPressed: () {},
//                 child: const Text('Navigate'),
//               ),
//               ElevatedButton(
//                 //     disabledColor: Colors.red,
//                 // disabledTextColor: Colors.black,

//                 onPressed: () {
//                   provider.updateV();
//                 },
//                 child: const Text('ChangeValue'),
//               ),
//             ],
//           ),
//         );
//       }),
//     );
//   }
// }
