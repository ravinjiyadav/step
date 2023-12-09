// ignore_for_file: prefer_const_literals_to_create_immutables, prefer_const_constructors
import 'package:flutter/material.dart';
import 'package:flutter_background_service/flutter_background_service.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:getwidget/getwidget.dart';
import 'package:provider/provider.dart';
import 'package:step_app/helper/database_helper.dart';
import 'package:step_app/logger/app_logger.dart';
import 'package:step_app/networking/dio_api.dart';
import 'package:step_app/screens/bottomNavigation/dashboard/dashboard_screen_provider.dart';
import 'package:step_app/routes/app_routes.dart';
import 'package:step_app/screens/bottomNavigation/settings/edit_profile/edit_profile_controller.dart';
import 'package:step_app/utilities/circular_progress_bar.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/common_method.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/image_utility.dart';
import 'package:step_app/utilities/shared_preference.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/utilities/text_size_utility.dart';
import 'package:step_app/widgets/buttons/custom_button.dart';
import 'package:step_app/widgets/snakbar_toast.dart';

//DashBoardScreenProvider dashBoardScreenProviderGlobal =DashBoardScreenProvider();

class DashBoardScreen extends StatefulWidget {
  const DashBoardScreen({Key? key}) : super(key: key);

  @override
  State<DashBoardScreen> createState() => _DashBoardScreenState();
}

class _DashBoardScreenState extends State<DashBoardScreen>
    with WidgetsBindingObserver {
  DashBoardScreenProvider dashBoardScreenProviderGlobal =
      DashBoardScreenProvider();
  final dbHelper = DatabaseHelper();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    WidgetsBinding.instance!.addObserver(this);

    context.read<DashBoardScreenProvider>().dashboardApiCallOrNot();
    dashBoardScreenProviderGlobal = context.read<DashBoardScreenProvider>();




   // _getRecords();

    // DateTime time = DateTime.parse("2023-12-07 10:49:54");
    //
    // Duration difference = DateTime.now().difference(time!);
    //
    // AppLogger.logD("Difference is : $difference");
    // AppLogger.logD("Difference is : ${difference.inMinutes}");
    //
     DateTime givenTime = DateTime.parse("2023-12-08 10:49:54");

    // Get the current date and time
    DateTime now = DateTime.now();


    // Check if the given time is from the previous day
    bool isPreviousDay = givenTime.isBefore(DateTime(now.year, now.month, now.day));

    // Print the result
    print("Is the given time from the previous day? $isPreviousDay");
    AppLogger.logD("getLastWalkSync ${Preference().getLastWalkSync()}");
    AppLogger.logD("getTotalStep ${Preference().getTotalStep()}");
    AppLogger.logD("getWalkId ${Preference().getWalkId()}");


    dashBoardScreenProviderGlobal.syncDataLogic();


    //
    // walkHours = (totalMinutes + totalDiffMinutes) ~/ 60; // ~ is the integer division operator
    // walkMinutes = (totalMinutes + totalDiffMinutes) % 60; //
    // walkSeconds = second;
  }

  final EditProfileController editProfileController = Get.find();

  void _getRecords() async {
    List<Map<String, dynamic>> records = await dbHelper.getRecords();
    print('Records: $records');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Container(
            width: getWidth(),
            height: double.infinity,
            decoration: BoxDecoration(
                image: DecorationImage(
                    image: ExactAssetImage(
                      ImageUtility.dashboardBg,
                    ),
                    fit: BoxFit.cover)),
            child: SafeArea(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: Consumer<DashBoardScreenProvider>(
                    builder: (context, provider, child) {
                  return provider.isLoading == true
                      ? Center(
                          child: CircularProgressIndicator(),
                        )
                      : (provider.dashboardDataModel?.data?.isBlank ?? true)
                          ? Center(
                              child: Text(
                                "No Data Found",
                                style: StyleUtility.ts14white400Soro
                                    .copyWith(color: ColorUtility.colorE8E8E8),
                              ),
                            )
                          : Column(
                              children: [
                                sizedboxheight(15),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    InkWell(
                                      onTap: () {
                                        Routes.settingScreen();
                                      },
                                      child: SizedBox(
                                        width: 28.w,
                                        child: Image.asset(
                                          ImageUtility.settingIcon,
                                          // fit: BoxFit.contain,
                                        ),
                                      ),
                                    ),
                                    Obx(
                                      () => Container(
                                        width: 35.h,
                                        height: 35.h,

                                        // height: 35.h,
                                        child: ClipRRect(
                                          borderRadius:
                                              borderRadiuscircular(20.h),
                                          child: InkWell(
                                            onTap: () {
                                              Routes.editProfileScreen();
                                            },
                                            child: cachedNetworkImageCustom(
                                                DioAPI.imageBaseURLProfilePic +
                                                    editProfileController
                                                        .userProfileData
                                                        .value
                                                        .profilePicName,
                                                errorIcon: Icons.person),
                                          ),
                                        ),
                                      ),
                                    )
                                  ],
                                ),
                                SizedBox(
                                  height: 34.h,
                                ),
                                Container(
                                  height: 227.sp,
                                  width: 227.sp,
                                  alignment: Alignment.center,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    gradient: LinearGradient(
                                        colors: ColorUtility
                                            .borderButtonColor20opacity),
                                  ),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      // testWidget(20),
                                      CustomPaint(
                                        foregroundPainter: MyPainter(
                                            lineColor: Colors.transparent,
                                            completeColor: ColorUtility
                                                .circleGradientColor,
                                            //  completePercent: 80,
                                            completePercent: provider
                                                .valueForCircularProgress,
                                            //  completePercent: 100,
                                            width: 8.0.sp),
                                        child: Container(
                                          margin: EdgeInsets.all(3.sp),
                                          width: 176.sp,
                                          height: 176.sp,
                                          decoration: BoxDecoration(
                                              color: Colors.white,
                                              borderRadius:
                                                  borderRadiuscircular(100)),
                                          child: Center(
                                              child: Column(
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            children: [
                                              Text(
                                                // "6,050",
                                                "${provider.totalSteps}",
                                                style: StyleUtility
                                                    .ts24white600SoroFBF8FF
                                                    .copyWith(
                                                        color: ColorUtility
                                                            .color0D0D0E),
                                              ),
                                              sizedboxheight(5),
                                              Text(
                                                // "/10,000",
                                                "/${provider.dashboardDataModel?.data?.maxSteps ?? "10000"}",
                                                style: StyleUtility
                                                    .ts16white400SoroFBF8FF
                                                    .copyWith(
                                                        color: ColorUtility
                                                            .color2F3034),
                                              ),
                                              sizedboxheight(10),
                                              Text(
                                                //  "450 Steps Left",
                                                "${10000 - provider.totalSteps} Steps Left",
                                                style: StyleUtility
                                                    .ts12white400Soro
                                                    .copyWith(
                                                        color: ColorUtility
                                                            .color2F3034),
                                              )
                                            ],
                                          )),
                                        ),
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
                                    containerTimer(
                                        // "01",
                                        provider.walkHours.toString(),
                                        ColorUtility.color0D0D0E,
                                        "Hours"),
                                    sizedboxGetwidth(0.04),
                                    containerTimer(
                                        // "46",
                                        provider.walkMinutes.toString(),
                                        ColorUtility.color0D0D0E,
                                        "Minute"),
                                    sizedboxGetwidth(0.04),
                                    containerTimer(
                                        //  "23",
                                        provider.walkSeconds.toString(),
                                        ColorUtility.color20CA3B,
                                        "Second")
                                  ],
                                ),
                                SizedBox(
                                  height: 24.h,
                                ),

                                GFProgressBar(
                                  padding:
                                      EdgeInsets.only(right: 45.w, left: 45.w),
                                  //  percentage: 0.5,
                                  //  percentage: 1.0,
                                  percentage:
                                      provider.valueForHorizontalProgress,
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

                                SizedBox(
                                  height: 10.h,
                                ),

                                Padding(
                                  padding: const EdgeInsets.only(right: 45.0),
                                  child: Align(
                                    alignment: Alignment.centerRight,
                                    child: Text(
                                      "6 Hours",
                                      // "${provider.walkHours} Hours",
                                      style: StyleUtility.ts14white400Soro
                                          .copyWith(
                                              color: ColorUtility.colorE8E8E8),
                                    ),
                                  ),
                                ),
                                SizedBox(
                                  height: 24.h,
                                ),

                                /// Temp code  Pedestrian Start

                                // Text(
                                //   'Pedestrian Status',
                                //   style: StyleUtility.ts14white400Soro
                                //       .copyWith(
                                //           color: ColorUtility.colorE8E8E8),
                                // ),
                                // Icon(
                                //   provider.status == 'walking'
                                //       ? Icons.directions_walk
                                //       : provider.status == 'stopped'
                                //           ? Icons.accessibility_new
                                //           : Icons.error,
                                //   color: Colors.white,
                                //   size: 50,
                                // ),
                                // Center(
                                //   child: Text(provider.status,
                                //       style: provider.status == 'walking' ||
                                //               provider.status == 'stopped'
                                //           ? StyleUtility.ts14white400Soro
                                //               .copyWith(
                                //                   color: ColorUtility
                                //                       .colorE8E8E8)
                                //           : StyleUtility.ts14white400Soro
                                //               .copyWith(color: Colors.red)),
                                // ),
                                //
                                // SizedBox(
                                //   height: 20.h,
                                // ),

                                /// Temp code Pedestrian End

                                provider.isWalking == false &&
                                        provider.startButtonShow == true
                                    ? CustomButton(
                                        onTap: () async {
                                          //  if (provider.getTotalWalKedTime() < 360) {
                                          if (provider.getTotalWalKedTime() <
                                              provider
                                                  .totalWalkMinuteForUserAdminSide) {
                                            // for 6 hour

                                            if (await provider
                                                    .checkPermission() ==
                                                true) {
                                              CommonMethod.showLoadingDialog(
                                                  context);
                                              provider.onStartButtonClick(
                                                  onSuccess: (msg) async {
                                                Navigator.pop(context);

                                                print(
                                                    "Total step when call ${provider.totalSteps}");

                                                // await initializeService();
                                                // final service =
                                                //     FlutterBackgroundService();
                                                //
                                                // service
                                                //     .startService(); // start send data services

                                                //Already add in provider
                                              }, onFailure: (msg) {
                                                Navigator.pop(context);
                                              });
                                            } else {
                                              showToast(
                                                  "Go to Your App Setting and allow physical activity permission to start walk.");
                                            }

                                            setState(() {});
                                          } else {
                                            showToast(
                                                "You can not start walk your time limit have fulled for today.");
                                          }
                                        },
                                        buttonText: "Start")
                                    : const SizedBox(),

                                // provider.isWalking == true
                                //     ? GestureDetector(
                                //         onTap: () {
                                //           setState(() {
                                //             provider
                                //                 .onStopButtonClick(); // Cancel the timer if it's running
                                //           });
                                //
                                //           final service =
                                //               FlutterBackgroundService();
                                //
                                //           service.invoke("stopService");
                                //         },
                                //         child: Container(
                                //           height: 48,
                                //           alignment: Alignment.center,
                                //           width: 343.w,
                                //           decoration: BoxDecoration(
                                //               color: ColorUtility.colorFBF8FF,
                                //               borderRadius:
                                //                   BorderRadius.circular(8.0)),
                                //           child: Text(
                                //             "Stop",
                                //             style: StyleUtility
                                //                 .soraRegular2F3034TextStyle
                                //                 .copyWith(
                                //                     color: ColorUtility
                                //                         .colorFC2E2E,
                                //                     fontSize: TextSizeUtility
                                //                         .textSize16),
                                //           ),
                                //         ),
                                //       )
                                //   : const SizedBox(),

                                // SizedBox(
                                //   height: 24.h,
                                // ),
                                // CustomButton(
                                //   buttonText: "Claim Your Reward",
                                //   buttonType: ButtonType.borderType,
                                //   onTap: () {
                                //     Routes.claimRewardScreen();
                                //   },
                                // )
                              ],
                            );
                }),
              ),
            )));
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      // Handle onResume event
      print('App has resumed');
      print('App has resumed ${dashBoardScreenProviderGlobal.totalSteps}');

      dashBoardScreenProviderGlobal.onResumeApp();
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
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
