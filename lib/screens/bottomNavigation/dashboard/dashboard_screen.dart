// // ignore_for_file: prefer_const_literals_to_create_immutables, prefer_const_constructors, use_build_context_synchronously
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:get/get.dart';
// import 'package:getwidget/getwidget.dart';
// import 'package:provider/provider.dart';
// import 'package:step_app/helper/database_helper.dart';
// import 'package:step_app/screens/bottomNavigation/dashboard/dashboard_screen_provider.dart';
// import 'package:step_app/screens/bottomNavigation/dashboard/widgets/dashboard_app_bar.dart';
// import 'package:step_app/screens/bottomNavigation/dashboard/widgets/ldp_notification_widget.dart';
// import 'package:step_app/screens/bottomNavigation/dashboard/widgets/step_progress_widget.dart';
// import 'package:step_app/screens/bottomNavigation/dashboard/widgets/timer_widget.dart';
// import 'package:step_app/screens/drawer_menu/edit_profile/edit_profile_controller.dart';
// import 'package:step_app/user_controller/user_controller.dart';
// import 'package:step_app/utilities/app_notifier.dart';
// import 'package:step_app/utilities/app_strings.dart';
// import 'package:step_app/utilities/color_utility.dart';
// import 'package:step_app/utilities/common_method.dart';
// import 'package:step_app/utilities/const_funtions.dart';
// import 'package:step_app/utilities/image_utility.dart';
// import 'package:step_app/utilities/shared_preference.dart';
// import 'package:step_app/utilities/style_utility.dart';
// import 'package:step_app/widgets/buttons/button.dart';
// import 'package:step_app/widgets/buttons/custom_button.dart';
// import 'package:step_app/widgets/no_data_found.dart';
// import 'common_menu_header_controller.dart';
//
// DashBoardScreenProvider dashBoardScreenProviderGlobal =
//     DashBoardScreenProvider();
//
// class DashBoardScreen extends StatefulWidget {
//   const DashBoardScreen({super.key});
//
//   @override
//   State<DashBoardScreen> createState() => _DashBoardScreenState();
// }
//
// class _DashBoardScreenState extends State<DashBoardScreen> {
//   final dbHelper = DatabaseHelper();
//
//   @override
//   void initState() {
//     super.initState();
//
//     context.read<DashBoardScreenProvider>().dashboardApiCallOrNot();
//     context.read<DashBoardScreenProvider>().getTotalStepFromDb();
//     context.read<DashBoardScreenProvider>().getDeviceName();
//     dashBoardScreenProviderGlobal = context.read<DashBoardScreenProvider>();
//
//     // for ldp
//
//     // dashboardController.getLdpOneQualifireDataApi();
//     // dashboardController.getLdpTwoQualifireDataApi();
//
//     //Notification module APi
//     dashboardController.getNotificationCount();
//   }
//
//   final EditProfileController editProfileController = Get.find();
//   final UserController userController = Get.find();
//   final DashboardController dashboardController = Get.find();
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//         body: SingleChildScrollView(
//       physics: NeverScrollableScrollPhysics(),
//       child: Container(
//           width: getWidth(),
//           height: getHeight(),
//           decoration: BoxDecoration(
//               image: DecorationImage(
//                   image: ExactAssetImage(
//                     ImageUtility.dashboardBg,
//                   ),
//                   fit: BoxFit.cover)),
//           child: SafeArea(
//             child: Padding(
//               padding: EdgeInsets.symmetric(horizontal: 16.w),
//               child: Column(
//                 children: [
//                   sizedboxheight(15),
//                   DashboardAppBar(
//                       userController: userController,
//                       dashboardController: dashboardController,
//                       editProfileController: editProfileController),
//                   Expanded(
//                     child: Consumer<DashBoardScreenProvider>(
//                         builder: (context, provider, child) {
//                       return provider.isLoading == true
//                           ? Center(
//                               child: circleProgressIndCustom(),
//                             )
//                           : (provider.dashboardDataModel?.data?.isBlank ?? true)
//                               ? noDataFound(text: 'No Data Found')
//                               : Column(
//                                                                     mainAxisAlignment:
//                                 MainAxisAlignment.center,
//                                                                     children: [
//                               StepProgressWidget(provider),
//                               SizedBox(
//                                 height: 34.h,
//                               ),
//                               TimerWidget(provider),
//                               SizedBox(
//                                 height: 34.h,
//                               ),
//                               GFProgressBar(
//                                 padding: EdgeInsets.only(
//                                     right: 45.w, left: 45.w),
//                                 percentage: provider
//                                     .valueForHorizontalProgress,
//                                 fromRightToLeft: false,
//                                 lineHeight: 7.0,
//                                 // circleWidth: 7.0,
//                                 onProgressChanged: (val) {},
//                                 radius: 180,
//                                 type: GFProgressType.linear,
//                                 backgroundColor: Colors.white,
//                                 linearGradient: LinearGradient(
//                                   colors:
//                                       ColorUtility.blueGradientColor,
//                                   // begin:
//                                 ),
//                               ),
//                               SizedBox(
//                                 height: 10.h,
//                               ),
//                               Padding(
//                                 padding: const EdgeInsets.only(
//                                     right: 45.0),
//                                 child: Align(
//                                   alignment: Alignment.centerRight,
//                                   child: Text(
//                                     "6 Hours",
//                                     // "${provider.walkHours} Hours",
//                                     style: StyleUtility
//                                         .ts14white400Soro
//                                         .copyWith(
//                                             color: ColorUtility
//                                                 .colorE8E8E8),
//                                   ),
//                                 ),
//                               ),
//                               SizedBox(
//                                 height: 24.h,
//                               ),
//                               provider.isWalking == false &&
//                                       provider.startButtonShow == true
//                                   ? CustomButton(
//                                       onTap: () async {
//                                         Preference.set10KStepSync(
//                                             false);
//                                         startWalkConfirm(
//                                             onYes: (value) async {
//                                           if (provider
//                                                   .getTotalWalKedTime() <
//                                               provider
//                                                   .totalWalkMinuteForUserAdminSide) {
//                                             // for 6 hour
//
//                                             if (await provider
//                                                     .checkPermission() ==
//                                                 true) {
//                                               provider
//                                                   .initPlatformState();
//
//                                               CommonMethod
//                                                   .showLoadingDialog(
//                                                       context);
//
//                                               provider
//                                                   .onStartButtonClick(
//                                                       onSuccess:
//                                                           (msg) async {
//                                                 Navigator.pop(
//                                                     context);
//
//                                                 // printDebugCustom(
//                                                 //     "Total step when call ${provider.totalSteps}");
//
//                                                 //Already add in provider
//                                               }, onFailure: (msg) {
//                                                 Navigator.pop(
//                                                     context);
//                                               });
//                                             } else {
//                                               AppNotifier
//                                                   .showErrorSnackBar(
//                                                       message:
//                                                         AppStrings.toastGoToYourAppSettingandAllowPhysicalActivityPermissionToStartWalk);
//                                               // showToast(
//                                               //     "Go to Your App Setting and allow physical activity permission to start walk.");
//                                             }
//
//                                             setState(() {});
//                                           } else {
//                                             AppNotifier.showErrorSnackBar(
//                                                 message:
//                                                    AppStrings.toastNowYouCantBegintheWalktheTimeisOverforToday);
//                                             // showToast(
//                                             //     "Now, you can't begin the walk; the time is over for today.");
//                                           }
//                                         });
//                                       },
//                                       buttonText: AppStrings.buttonStart)
//                                   : const SizedBox(),
//                               SizedBox(
//                                 height: 54.h,
//                               ),
//                                                                     ],
//                                                                   );
//                     }),
//                   ),
//                 ],
//               ),
//             ),
//           )),
//     ));
//   }
//
//   Future<void> startWalkConfirm({required ValueChanged<String> onYes}) async {
//     await showDialog(
//       context: Get.context!,
//       builder: (BuildContext context) {
//         return AlertDialog(
//           backgroundColor: ColorUtility.bgColor,
//           titlePadding: EdgeInsets.all(22.h).copyWith(bottom: 5.h),
//           contentPadding: EdgeInsets.all(16.h),
//           shape:
//               RoundedRectangleBorder(borderRadius: borderRadiuscircular(8.r)),
//           content: SizedBox(
//             width: double.infinity,
//             child: Row(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               mainAxisAlignment: MainAxisAlignment.start,
//               children: [
//                 Expanded(
//                   child: Text("Are you ready to start your walk?",
//                       textAlign: TextAlign.center,
//                       style: StyleUtility.ts14white400Soro),
//                 ),
//               ],
//             ),
//           ),
//           actionsAlignment: MainAxisAlignment.center,
//           actions: <Widget>[
//             Button(
//               onPressed: () {
//                 Navigator.pop(context);
//                 onYes.call("");
//               },
//               buttonName: AppStrings.buttonYes,
//               btnWidth: getWidth(0.23),
//               btnHeight: getHeight(0.045),
//               btnfontsize: 12.sp,
//               borderRadius: borderRadiuscircular(3.r),
//             ),
//             sizedboxWidth(10),
//             Button(
//               onPressed: () {
//                 Navigator.pop(context);
//               },
//               buttonName: AppStrings.buttonNo,
//               btnWidth: getWidth(0.23),
//               btnHeight: getHeight(0.045),
//               btnfontsize: 12.sp,
//               borderRadius: borderRadiuscircular(3.r),
//             ),
//           ],
//         );
//       },
//     );
//   }
// }

// ignore_for_file: prefer_const_literals_to_create_immutables, prefer_const_constructors, use_build_context_synchronously
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:getwidget/getwidget.dart';
import 'package:provider/provider.dart';
import 'package:step_app/helper/database_helper.dart';
import 'package:step_app/screens/bottomNavigation/common_header/common_menu_header.dart';
import 'package:step_app/screens/bottomNavigation/dashboard/dashboard_screen_provider.dart';
import 'package:step_app/screens/bottomNavigation/dashboard/widgets/dashboard_app_bar.dart';
import 'package:step_app/screens/bottomNavigation/dashboard/widgets/ldp_notification_widget.dart';
import 'package:step_app/screens/bottomNavigation/dashboard/widgets/step_progress_widget.dart';
import 'package:step_app/screens/bottomNavigation/dashboard/widgets/timer_widget.dart';
import 'package:step_app/screens/drawer_menu/edit_profile/edit_profile_controller.dart';
import 'package:step_app/user_controller/user_controller.dart';
import 'package:step_app/utilities/app_notifier.dart';
import 'package:step_app/utilities/app_strings.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/common_method.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/image_utility.dart';
import 'package:step_app/utilities/shared_preference.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/utilities/text_size_utility.dart';
import 'package:step_app/widgets/buttons/button.dart';
import 'package:step_app/widgets/buttons/custom_button.dart';
import 'package:step_app/widgets/no_data_found.dart';
import 'dashboard_controller.dart';

DashBoardScreenProvider dashBoardScreenProviderGlobal =
    DashBoardScreenProvider();

class DashBoardScreen extends StatefulWidget {
  const DashBoardScreen({super.key});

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

    // dashboardController.getLdpOneQualifireDataApi();
    // dashboardController.getLdpTwoQualifireDataApi();

    //Notification module APi
    //  dashboardController.getNotificationCount();
  }

  final EditProfileController editProfileController = Get.find();
  final UserController userController = Get.find();
  final DashboardController dashboardController = Get.find();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: ColorUtility.color0E0E0F,
        // backgroundColor: Colors.black,
        body: Container(
            width: getWidth(),
            height: getHeight(),
            // decoration: BoxDecoration(
            //     image: DecorationImage(
            //         image: ExactAssetImage(
            //           ImageUtility.dashboardBg,
            //         ),
            //         fit: BoxFit.cover)),
            child: SafeArea(
              child: Column(
                children: [
                  SizedBox(height: 10.h),
                  Padding(
                    padding: EdgeInsets.only(left: 16.w, right: 16.w),
                    child:
                        // DashboardAppBar(
                        //     userController: userController,
                        //     dashboardController: dashboardController,
                        //     editProfileController: editProfileController),

                        CommonMenuHeader(),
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
                              : Stack(
                                  children: [
                                    Container(
                                      alignment: Alignment.bottomCenter,
                                      child: Image.asset(
                                        ImageUtility.dashboardFooterBg,
                                        width: double.infinity,
                                        height: 139.h,
                                        fit: BoxFit.fill,
                                      ),
                                    ),
                                    Container(
                                      alignment: Alignment.bottomCenter,
                                      child: Image.asset(
                                        ImageUtility.dashboardFooterGif,
                                        width: double.infinity,
                                        height: 139.h,
                                        fit: BoxFit.fill,
                                      ),
                                    ),
                                    SingleChildScrollView(
                                      child: Column(
                                        children: [
                                          Container(
                                            padding: EdgeInsets.only(
                                                left: 16.w, top: 12.h),
                                            alignment: Alignment.centerLeft,
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  "Hello,",
                                                  style: StyleUtility
                                                      .ts24white600SoroFBF8FF
                                                      .copyWith(
                                                          fontSize:
                                                              TextSizeUtility
                                                                  .textSize18
                                                                  .sp),
                                                ),
                                                Row(
                                                  children: [
                                                    Flexible(
                                                      child: Text(
                                                          editProfileController
                                                                      .userProfileData
                                                                      .value
                                                                      .firstName !=
                                                                  ""
                                                              ? editProfileController
                                                                  .userProfileData
                                                                  .value
                                                                  .firstName
                                                              : "StepMint User",
                                                          style: StyleUtility
                                                              .ts24white600SoroFBF8FF
                                                              .copyWith(
                                                                  fontSize:
                                                                      TextSizeUtility
                                                                          .textSize18
                                                                          .sp),
                                                          maxLines: 1,
                                                          // Ensures single-line text
                                                          overflow: TextOverflow
                                                              .ellipsis),
                                                    ),
                                                    Padding(
                                                      padding: EdgeInsets.only(
                                                          left: 2.w,
                                                          right: 10.w),
                                                      child: Image.asset(
                                                        ImageUtility.helloIcon,
                                                        width: 32.w,
                                                        height: 32.w,
                                                        fit: BoxFit.fill,
                                                      ),
                                                    )
                                                  ],
                                                ),
                                              ],
                                            ),
                                          ),
                                          StepProgressWidget(provider),
                                          SizedBox(
                                            //  height: 34.h,
                                            height: 10.h,
                                          ),
                                          Text(
                                            CommonMethod.getDate(
                                                DateTime.now()),
                                            // DateTime.now().toString(),
                                            style: StyleUtility
                                                .soraRegularFFFFFTextStyle
                                                .copyWith(
                                                    fontSize: TextSizeUtility
                                                        .textSize10.sp),
                                          ),
                                          TimerWidget(provider),
                                          SizedBox(
                                            height: 34.h,
                                          ),
                                          GFProgressBar(
                                            padding: EdgeInsets.only(
                                                right: 61.w, left: 61.w),
                                            percentage: provider
                                                .valueForHorizontalProgress,
                                            fromRightToLeft: false,
                                            lineHeight: 7.0,
                                            // circleWidth: 7.0,
                                            onProgressChanged: (val) {},
                                            radius: 180,
                                            type: GFProgressType.linear,
                                            backgroundColor:
                                                ColorUtility.color434343,
                                            linearGradient: LinearGradient(
                                              colors: ColorUtility
                                                  .blueGradientColor,
                                              // begin:
                                            ),
                                          ),
                                          SizedBox(
                                            height: 7.h,
                                          ),
                                          Padding(
                                            padding: const EdgeInsets.only(
                                                right: 61.0),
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
                                            height: 18.h,
                                          ),
                                          provider.isWalking == false &&
                                                  provider.startButtonShow ==
                                                      true
                                              ? Padding(
                                                  padding: EdgeInsets.only(
                                                      left: 16.w, right: 16.w),
                                                  child: CustomButton(
                                                      onTap: () async {
                                                        Preference
                                                            .set10KStepSync(
                                                                false);
                                                        startWalkConfirm(onYes:
                                                            (value) async {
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

                                                              provider.onStartButtonClick(
                                                                  onSuccess:
                                                                      (msg) async {
                                                                Navigator.pop(
                                                                    context);

                                                                // printDebugCustom(
                                                                //     "Total step when call ${provider.totalSteps}");

                                                                //Already add in provider
                                                              }, onFailure:
                                                                      (msg) {
                                                                Navigator.pop(
                                                                    context);
                                                              });
                                                            } else {
                                                              AppNotifier.showErrorSnackBar(
                                                                  message:
                                                                      AppStrings
                                                                          .toastGoToYourAppSettingandAllowPhysicalActivityPermissionToStartWalk);
                                                              // showToast(
                                                              //     "Go to Your App Setting and allow physical activity permission to start walk.");
                                                            }

                                                            setState(() {});
                                                          } else {
                                                            AppNotifier.showErrorSnackBar(
                                                                message: AppStrings
                                                                    .toastNowYouCantBegintheWalktheTimeisOverforToday);
                                                            // showToast(
                                                            //     "Now, you can't begin the walk; the time is over for today.");
                                                          }
                                                        });
                                                      },
                                                      buttonText: AppStrings
                                                          .buttonStart),
                                                )
                                              : const SizedBox(),
                                          SizedBox(
                                            //  height: 54.h,
                                            height: 20.h,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                );
                    }),
                  ),
                ],
              ),
            )));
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
                  child: Text("Are you ready to start your walk?",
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
              buttonName: AppStrings.buttonYes,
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
              buttonName: AppStrings.buttonNo,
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
