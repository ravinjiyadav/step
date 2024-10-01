// ignore_for_file: prefer_const_literals_to_create_immutables, prefer_const_constructors, use_build_context_synchronously
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:getwidget/getwidget.dart';
import 'package:provider/provider.dart';
import 'package:step_app/helper/database_helper.dart';
import 'package:step_app/networking/dio_api.dart';
import 'package:step_app/screens/bottomNavigation/dashboard/dashboard_screen_provider.dart';
import 'package:step_app/routes/app_routes.dart';
import 'package:step_app/screens/bottomNavigation/ldp_module/ldp_qrcode_showing_dialog.dart';
import 'package:step_app/screens/drawer_menu/edit_profile/edit_profile_controller.dart';
import 'package:step_app/user_controller/user_controller.dart';
import 'package:step_app/utilities/circular_progress_bar.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/common_method.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/image_utility.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/utilities/text_size_utility.dart';
import 'package:step_app/widgets/buttons/button.dart';
import 'package:step_app/widgets/buttons/custom_button.dart';
import 'package:step_app/widgets/no_data_found.dart';
import 'package:step_app/widgets/snakbar_toast.dart';

import 'dashboard_controller.dart';

DashBoardScreenProvider dashBoardScreenProviderGlobal =
    DashBoardScreenProvider();

class DashBoardScreen extends StatefulWidget {
  const DashBoardScreen({Key? key}) : super(key: key);

  @override
  State<DashBoardScreen> createState() => _DashBoardScreenState();
}

class _DashBoardScreenState extends State<DashBoardScreen> {
  final dbHelper = DatabaseHelper();

  @override
  void initState() {
    super.initState();

    context.read<DashBoardScreenProvider>().dashboardApiCallOrNot();
    context.read<DashBoardScreenProvider>().getTotalStepFromDb();
    context.read<DashBoardScreenProvider>().getDeviceName();
    dashBoardScreenProviderGlobal = context.read<DashBoardScreenProvider>();

    // for ldp

    dashboardController.getLdpOneQualifireDataApi();
    dashboardController.getLdpTwoQualifireDataApi();
  }

  final EditProfileController editProfileController = Get.find();
  final UserController userController = Get.find();
  final DashboardController dashboardController = Get.find();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: SingleChildScrollView(
      physics: NeverScrollableScrollPhysics(),
      child: Container(
          width: getWidth(),
          height: getHeight(),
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
                  sizedboxheight(15),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      InkWell(
                        onTap: () {
                          Routes.drawerMenuScreen().then((value) {
                            dashboardController.getLdpOneQualifireDataApi();
                            dashboardController.getLdpTwoQualifireDataApi();
                          });
                        },
                        child: SizedBox(
                          width: 28.w,
                          child: Image.asset(
                            ImageUtility.menuIcon,
                            // fit: BoxFit.contain,
                          ),
                        ),
                      ),
                      Obx(
                        () => Row(
                          children: [
                            // Text(
                            //   'Login : ',
                            //   style:
                            //       StyleUtility.ts12white300Soro,
                            // ),

                            // dashboardController
                            //             .ldpOneQualifyUserModel
                            //             .value
                            //             .qrCodeBtnEnable ||
                            //         dashboardController
                            //             .ldpTwoQualifyUserModel
                            //             .value
                            //             .qrCodeBtnEnable
                            //     ? Button(
                            //         onPressed: () {
                            //           showdialogLdpQrCodeView(
                            //               dashboardController
                            //                   .ldpOneQualifyUserModel
                            //                   .value
                            //                   .qrCode,
                            //               dashboardController
                            //                   .ldpTwoQualifyUserModel
                            //                   .value
                            //                   .qrCode);
                            //         },
                            //         buttonName: 'Get QR Code',
                            //         btnWidth: 105.w,
                            //         btnHeight: 35.h,
                            //         btnfontsize: 11.5.sp,
                            //         borderRadius:
                            //             borderRadiuscircular(10.r),
                            //       )
                            //     : Container(),

                            sizedboxWidth(15),
                            getAddreeLast4digitWidget(
                                userController.userData.value.bnbAddress),
                            sizedboxWidth(15),
                            Container(
                              width: 36.h,
                              height: 36.h,
                              decoration: BoxDecoration(
                                  border: borderCustom(),
                                  borderRadius: borderRadiuscircular(18.h)),
                              // height: 35.h,
                              child: ClipRRect(
                                borderRadius: borderRadiuscircular(20.h),
                                child: InkWell(
                                  onTap: () {
                                    Routes.editProfileScreen();
                                  },
                                  child: cachedNetworkImageCustom(
                                      DioAPI.imageBaseURLProfilePic +
                                          editProfileController.userProfileData
                                              .value.profilePicName,
                                      errorIcon: Icons.person),
                                ),
                              ),
                            ),
                          ],
                        ),
                      )
                    ],
                  ),
                  Expanded(
                    child: Consumer<DashBoardScreenProvider>(
                        builder: (context, provider, child) {
                      return provider.isLoading == true
                          ? Center(
                              child: circleProgressIndCustom(),
                            )
                          : (provider.dashboardDataModel?.data?.isBlank ?? true)
                              ? noDataFound(text: 'No Data Found')
                              : Column(
                                  children: [
                                    // sizedboxheight(15),
                                    // Row(
                                    //   mainAxisAlignment:
                                    //       MainAxisAlignment.spaceBetween,
                                    //   children: [
                                    //     InkWell(
                                    //       onTap: () {
                                    //         Routes.drawerMenuScreen().then((value) {
                                    //
                                    //           dashboardController.getLdpOneQualifireDataApi();
                                    //           dashboardController.getLdpTwoQualifireDataApi();
                                    //
                                    //         });
                                    //       },
                                    //       child: SizedBox(
                                    //         width: 28.w,
                                    //         child: Image.asset(
                                    //           ImageUtility.menuIcon,
                                    //           // fit: BoxFit.contain,
                                    //         ),
                                    //       ),
                                    //     ),
                                    //     Obx(
                                    //       () => Row(
                                    //         children: [
                                    //           // Text(
                                    //           //   'Login : ',
                                    //           //   style:
                                    //           //       StyleUtility.ts12white300Soro,
                                    //           // ),
                                    //
                                    //           // dashboardController
                                    //           //             .ldpOneQualifyUserModel
                                    //           //             .value
                                    //           //             .qrCodeBtnEnable ||
                                    //           //         dashboardController
                                    //           //             .ldpTwoQualifyUserModel
                                    //           //             .value
                                    //           //             .qrCodeBtnEnable
                                    //           //     ? Button(
                                    //           //         onPressed: () {
                                    //           //           showdialogLdpQrCodeView(
                                    //           //               dashboardController
                                    //           //                   .ldpOneQualifyUserModel
                                    //           //                   .value
                                    //           //                   .qrCode,
                                    //           //               dashboardController
                                    //           //                   .ldpTwoQualifyUserModel
                                    //           //                   .value
                                    //           //                   .qrCode);
                                    //           //         },
                                    //           //         buttonName: 'Get QR Code',
                                    //           //         btnWidth: 105.w,
                                    //           //         btnHeight: 35.h,
                                    //           //         btnfontsize: 11.5.sp,
                                    //           //         borderRadius:
                                    //           //             borderRadiuscircular(10.r),
                                    //           //       )
                                    //           //     : Container(),
                                    //
                                    //
                                    //           sizedboxWidth(15),
                                    //           getAddreeLast4digitWidget(userController
                                    //               .userData.value.bnbAddress),
                                    //           sizedboxWidth(15),
                                    //           Container(
                                    //             width: 36.h,
                                    //             height: 36.h,
                                    //             decoration: BoxDecoration(
                                    //                 border: borderCustom(),
                                    //                 borderRadius:
                                    //                     borderRadiuscircular(18.h)),
                                    //             // height: 35.h,
                                    //             child: ClipRRect(
                                    //               borderRadius:
                                    //                   borderRadiuscircular(20.h),
                                    //               child: InkWell(
                                    //                 onTap: () {
                                    //                   Routes.editProfileScreen();
                                    //                 },
                                    //                 child: cachedNetworkImageCustom(
                                    //                     DioAPI.imageBaseURLProfilePic +
                                    //                         editProfileController
                                    //                             .userProfileData
                                    //                             .value
                                    //                             .profilePicName,
                                    //                     errorIcon: Icons.person),
                                    //               ),
                                    //             ),
                                    //           ),
                                    //         ],
                                    //       ),
                                    //     )
                                    //   ],
                                    // ),

                                    GetBuilder<DashboardController>(
                                        builder: (controller) {
                                      return Column(
                                        children: [
                                          //LDP 1
                                          dashboardController
                                                      .ldpOneQualifyUserModel
                                                      .value
                                                      .congratulationDialogAccess ||
                                                  dashboardController
                                                      .ldpTwoQualifyUserModel
                                                      .value
                                                      .congratulationDialogAccess
                                              ? Container(
                                                  margin: EdgeInsets.only(
                                                      top: 5.sp),
                                                  child:
                                                      // Text(
                                                      //   // dashboardController
                                                      //   //     .ldpOneQualifyUserModel
                                                      //   //     .value
                                                      //   //     .paymentEnableMeansSecondQualifire
                                                      //   //     ? "You are Re-Qualified for the LDP-1 programme."
                                                      //   //     : "You are Qualified for the LDP-1 programme.",
                                                      //
                                                      //   "Congratulations! You are qualified for LDP program.",
                                                      //
                                                      //   style: StyleUtility.inputTextStyle
                                                      //       .copyWith(color: Colors.white,
                                                      //       fontSize: TextSizeUtility.textSize14.sp),
                                                      //   textAlign: TextAlign.center,
                                                      // ),

                                                      ShaderMask(
                                                    blendMode: BlendMode.srcIn,
                                                    shaderCallback: (bounds) =>
                                                        gradient.createShader(
                                                      Rect.fromLTWH(
                                                          0,
                                                          0,
                                                          bounds.width,
                                                          bounds.height),
                                                    ),
                                                    child: Text(
                                                        "Congratulations! You are qualified for LDP program.",
                                                        style: StyleUtility
                                                            .inputTextStyle
                                                            .copyWith(
                                                                color: Colors
                                                                    .white,
                                                                fontSize:
                                                                    TextSizeUtility
                                                                        .textSize14
                                                                        .sp),
                                                        textAlign:
                                                            TextAlign.center),
                                                  ))
                                              : SizedBox(),

                                          // //LDP 2
                                          // dashboardController.ldpTwoQualifyUserModel.value.congratulationDialogAccess  ?
                                          // Container(
                                          //   margin: EdgeInsets.only(top: 5.sp),
                                          //   child: Text(
                                          //     dashboardController
                                          //         .ldpTwoQualifyUserModel
                                          //         .value
                                          //         .paymentEnableMeansSecondQualifire
                                          //         ? "You are Re-Qualified for the LDP-2 programme."
                                          //         : "You are Qualified for the LDP-2 programme.",
                                          //     style: StyleUtility.inputTextStyle
                                          //         .copyWith(color: Colors.white,
                                          //         fontSize: TextSizeUtility.textSize14.sp),
                                          //   ),
                                          // ):SizedBox(),
                                        ],
                                      );
                                    }),

                                    Expanded(
                                        child: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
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
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            children: [
                                              // testWidget(20),
                                              CustomPaint(
                                                foregroundPainter: MyPainter(
                                                    lineColor:
                                                        Colors.transparent,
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
                                                          borderRadiuscircular(
                                                              100)),
                                                  child: Center(
                                                      child: Column(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .center,
                                                    children: [
                                                      Text(
                                                        // "6,050",
                                                        provider.totalSteps >
                                                                10000
                                                            ? "10000"
                                                            : provider.totalSteps <
                                                                    0
                                                                ? "0"
                                                                : "${provider.totalSteps}",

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
                                                        (10000 -
                                                                    provider
                                                                        .totalSteps) >=
                                                                0
                                                            ? "${10000 - provider.totalSteps} Steps Left"
                                                            : "0 Steps Left",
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
                                          height: 34.h,
                                        ),
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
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
                                          height: 34.h,
                                        ),

                                        GFProgressBar(
                                          padding: EdgeInsets.only(
                                              right: 45.w, left: 45.w),
                                          //  percentage: 0.5,
                                          //  percentage: 1.0,
                                          percentage: provider
                                              .valueForHorizontalProgress,
                                          fromRightToLeft: false,
                                          lineHeight: 7.0,
                                          // circleWidth: 7.0,
                                          onProgressChanged: (val) {},
                                          radius: 180,
                                          type: GFProgressType.linear,
                                          backgroundColor: Colors.white,
                                          linearGradient: LinearGradient(
                                            colors:
                                                ColorUtility.blueGradientColor,
                                            // begin:
                                          ),
                                        ),

                                        SizedBox(
                                          height: 10.h,
                                        ),

                                        Padding(
                                          padding: const EdgeInsets.only(
                                              right: 45.0),
                                          child: Align(
                                            alignment: Alignment.centerRight,
                                            child: Text(
                                              "6 Hours",
                                              // "${provider.walkHours} Hours",
                                              style: StyleUtility
                                                  .ts14white400Soro
                                                  .copyWith(
                                                      color: ColorUtility
                                                          .colorE8E8E8),
                                            ),
                                          ),
                                        ),
                                        SizedBox(
                                          height: 24.h,
                                        ),

                                        provider.isWalking == false &&
                                                provider.startButtonShow == true
                                            ? CustomButton(
                                                onTap: () async {
                                                  startWalkConfirm(
                                                      onYes: (value) async {
                                                    if (provider
                                                            .getTotalWalKedTime() <
                                                        provider
                                                            .totalWalkMinuteForUserAdminSide) {
                                                      // for 6 hour

                                                      if (await provider
                                                              .checkPermission() ==
                                                          true) {
                                                        provider
                                                            .initPlatformState();

                                                        CommonMethod
                                                            .showLoadingDialog(
                                                                context);

                                                        provider
                                                            .onStartButtonClick(
                                                                onSuccess:
                                                                    (msg) async {
                                                          Navigator.pop(
                                                              context);

                                                          // printDebugCustom(
                                                          //     "Total step when call ${provider.totalSteps}");

                                                          //Already add in provider
                                                        }, onFailure: (msg) {
                                                          Navigator.pop(
                                                              context);
                                                        });
                                                      } else {
                                                        showToast(
                                                            "Go to Your App Setting and allow physical activity permission to start walk.");
                                                      }

                                                      setState(() {});
                                                    } else {
                                                      showToast(
                                                          "Now, you can't begin the walk; the time is over for today.");
                                                    }
                                                  });
                                                },

                                                // onTap: () async {
                                                //   if (provider
                                                //           .getTotalWalKedTime() <
                                                //       provider
                                                //           .totalWalkMinuteForUserAdminSide) {
                                                //     // for 6 hour
                                                //
                                                //     if (await provider
                                                //             .checkPermission() ==
                                                //         true) {
                                                //       provider.initPlatformState();
                                                //       CommonMethod
                                                //           .showLoadingDialog(
                                                //               context);
                                                //       provider.onStartButtonClick(
                                                //           onSuccess: (msg) async {
                                                //         Navigator.pop(context);
                                                //
                                                //         printDebugCustom(
                                                //             "Total step when call ${provider.totalSteps}");
                                                //
                                                //         //Already add in provider
                                                //       }, onFailure: (msg) {
                                                //         Navigator.pop(context);
                                                //       });
                                                //     } else {
                                                //       showToast(
                                                //           "Go to Your App Setting and allow physical activity permission to start walk.");
                                                //     }
                                                //
                                                //     setState(() {});
                                                //   } else {
                                                //     showToast(
                                                //         "Now, you can't begin the walk; the time is over for today.");
                                                //   }
                                                // },
                                                buttonText: "Start")
                                            : const SizedBox(),

                                        SizedBox(
                                          height: 54.h,
                                        ),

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
                                    ))
                                  ],
                                );
                    }),
                  ),
                ],
              ),
            ),
          )),
    ));
  }

  Future<void> startWalkConfirm({required ValueChanged<String> onYes}) async {
    await showDialog(
      context: Get.context!,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: ColorUtility.bgColor,
          titlePadding: EdgeInsets.all(22.h).copyWith(bottom: 5.h),
          contentPadding: EdgeInsets.all(16.h),
          shape:
              RoundedRectangleBorder(borderRadius: borderRadiuscircular(8.r)),
          content: SizedBox(
            width: double.infinity,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Expanded(
                  child: Text("Are you sure?",
                      textAlign: TextAlign.center,
                      style: StyleUtility.ts14white400Soro),
                ),
              ],
            ),
          ),
          actionsAlignment: MainAxisAlignment.center,
          actions: <Widget>[
            Button(
              onPressed: () {
                Navigator.pop(context);
                onYes.call("");
              },
              buttonName: 'Yes',
              btnWidth: getWidth(0.23),
              btnHeight: getHeight(0.045),
              btnfontsize: 12.sp,
              borderRadius: borderRadiuscircular(3.r),
            ),
            sizedboxWidth(10),
            Button(
              onPressed: () {
                Navigator.pop(context);
              },
              buttonName: 'No',
              btnWidth: getWidth(0.23),
              btnHeight: getHeight(0.045),
              btnfontsize: 12.sp,
              borderRadius: borderRadiuscircular(3.r),
            ),
          ],
        );
      },
    );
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
